-- The engraved map of the world: the land in hexes, the towns as woodcuts, roads, rails, rivers and the shore.
-- The drawing code came over from the old game. A picture is worked out once, kept as strokes and shown again
-- from them: the reader carries out about a thousand drawing commands a frame.
local S = Sim
local Wd, Town, hash = S.W, S.Town, S.hash
local M = { big = false }
S.Map = M
local fl, max, min, abs = math.floor, math.max, math.min, math.abs
local function round(v) return fl(v + 0.5) end
local clamp = S.clamp
local YA, YB, MIDY = 82, 575, 319
local VX, VY = {40,40,0,-40,-40,0}, {-23,23,46,23,-23,-46}
local rec, spent, seed = {}, 0, 0
local BLACK, WHITE = {fill=true}, {fill=true, color=0}
local V = {}
local function rect(x, y, w, h, style, g)
  local top, bottom = max(YA, y), min(YB + 1, y + h)
  if top >= bottom then return end
  if g then g:rect(x, top, w, bottom - top, style == 0 and WHITE or BLACK)
  else rec[#rec + 1] = { x, top, w, bottom - top, style } end
end
function V.cut(x, y, w, h) rect(x, y, w, h, 0) end
function V.ink(x, y, w, h) rect(x, y, w, h, 1) end
function V.box(x, y, w, h) rect(x, y, w, h, 3) end
local function label(x, y, s, size) rec[#rec + 1] = { x, y, s, size, 2 } end
local function roll(i, s, n) return hash(seed, i, s) % n + 1 end
-- the land as the old drawing code asks for it
local function W(i) local c = Wd.raw(i); if c == 's' then return 0 elseif c == 'l' then return 1 end end
local function T(i) local c = Wd.raw(i); return c == 'm' and 3 or (c == 'h' or c == 'H') and 2 or 1 end
local function B(i) local c = Wd.raw(i); return (c == 'f' or c == 'H') and 1 or c == 'a' and 2 or c == 'p' and 3 or 5 end
local function Z(i) local _, y = Wd.xy(i); return y < Wd.h // 3 and 1 or 2 end
local function ice() return false end
local near, ekey = Wd.side, Wd.ekey

local MAP_BUDGET, MAX_PTS = 560, 56
-- What the reader takes in one frame is learnt from its refusals: each one makes the next picture lighter
local budget = MAP_BUDGET
-- a stroke is kept as a string, two bytes a coordinate (offset by 1024): a table of numbers would cost the reader
-- about eight times the memory, and the map holds some four hundred strokes
local function traceLine(g, pts)
  local _, err = g:polyline(pts)
  if err == 'limit_exceeded' then error(err, 0) end
end
local function storeStroke(pts, g)
  if #pts < 4 then return end
  if g then return traceLine(g, pts) end
  spent = spent + 1
  rec[#rec + 1] = S.Iso.pack(pts)
end
local function ink(x, y, w, h) spent = spent + 1; V.ink(x, y, w, h) end
-- Cut a segment to the map area; nil when it lies outside
local function clip(x1, y1, x2, y2)
  if x1 >= 0 and x2 >= 0 and x1 <= 479 and x2 <= 479 and y1 >= YA and y2 >= YA and y1 <= YB and y2 <= YB then
    return fl(x1 + 0.5), fl(y1 + 0.5), fl(x2 + 0.5), fl(y2 + 0.5)
  end
  local t0, t1, dx, dy = 0, 1, x2 - x1, y2 - y1
  for s = 1, 4 do
    local p = s == 1 and -dx or s == 2 and dx or s == 3 and -dy or dy
    local q = s == 1 and x1 or s == 2 and 479 - x1 or s == 3 and y1 - YA or YB - y1
    if p == 0 then if q < 0 then return nil end
    else
      local r = q / p
      if p < 0 then if r > t1 then return nil elseif r > t0 then t0 = r end
      else if r < t0 then return nil elseif r < t1 then t1 = r end end
    end
  end
  return round(x1 + t0 * dx), round(y1 + t0 * dy), round(x1 + t1 * dx), round(y1 + t1 * dy)
end

-- Towns, selected hexes and landscape ornaments bypass the road graph.
-- Clip only paths crossing the viewport. Keep disconnected runs separate.
local function stroke(pts, g)
  for i = 2, #pts, 2 do
    if pts[i] < YA or pts[i] > YB or pts[i-1] < 0 or pts[i-1] > 479 then
      local run = {}
      for j = 1, #pts - 3, 2 do
        local x, y, u, v = clip(pts[j], pts[j+1], pts[j+2], pts[j+3])
        if x then
          if #run == 0 or x ~= run[#run-1] or y ~= run[#run] then
            storeStroke(run, g)
            run = { x, y }
          end
          run[#run+1], run[#run+2] = u, v
        end
      end
      storeStroke(run, g)
      return
    end
  end
  storeStroke(pts, g)
end

-- A pen collects segments in any order and then draws them in as few strokes as it can, going back over
-- its own line when that is cheaper than lifting
-- Flat adjacency lists avoid one Lua table per point. Screen coordinates fit in a single integer.
local function newPen() return { id = {}, pos = {}, head = {}, dest = {}, prev = {} } end
local function edge(pen, a, b)
  local k = #pen.dest + 1
  pen.dest[k], pen.prev[k], pen.head[a] = b, pen.head[a], k
end
local function vertex(pen, x, y)
  local key = x * 1024 + y
  local v = pen.id[key]
  if not v then v = #pen.pos + 1; pen.id[key], pen.pos[v], pen.head[v] = v, key, 0 end
  return v
end
local function seg(pen, x1, y1, x2, y2)
  x1, y1, x2, y2 = clip(x1, y1, x2, y2)
  if not x1 or (x1 == x2 and y1 == y2) then return end
  local a, b = vertex(pen, x1, y1), vertex(pen, x2, y2)
  local k = pen.head[a]
  while k ~= 0 do
    if pen.dest[k] == b then return end
    k = pen.prev[k]
  end
  edge(pen, a, b); edge(pen, b, a)
end
local function ply(pen, pts) for k = 1, #pts - 3, 2 do seg(pen, pts[k], pts[k + 1], pts[k + 2], pts[k + 3]) end end
local function drawPen(pen)
  local out, head, dest, prev = {}, pen.head, pen.dest, pen.prev
  local function put(v)
    if #out >= MAX_PTS * 2 then
      local x, y = out[#out - 1], out[#out]
      storeStroke(out); out = { x, y }
    end
    local xy = pen.pos[v]
    out[#out + 1] = xy // 1024; out[#out + 1] = xy % 1024
  end
  -- the next line from here, taken off the lists of both its ends
  local function take(v)
    local k = head[v]
    if k == 0 then return end
    local w = dest[k]
    head[v] = prev[k]
    -- Swap the reverse edge with the head, keeping the traversal order stable.
    local top = head[w]
    k = top
    while dest[k] ~= v do k = prev[k] end
    dest[k], head[w] = dest[top], prev[top]
    return w
  end
  local function walk(s)
    local st = { s }
    out = {}; put(s)
    while #st > 0 do
      local v = st[#st]
      local w = take(v)
      if w then st[#st + 1] = w; put(w)
      else
        -- dead end: walk back to the last fork
        local k = #st - 1
        while k > 0 and head[st[k]] == 0 do k = k - 1 end
        if k == 0 then break end
        if #st - k <= 24 then for j = #st - 1, k, -1 do put(st[j]) end
        else storeStroke(out); out = {}; put(st[k]) end
        for j = #st, k + 1, -1 do st[j] = nil end
      end
    end
    storeStroke(out); out = {}
  end
  -- loose ends first: an open line is then drawn from end to end
  for v = 1, #pen.pos do if head[v] ~= 0 and prev[head[v]] == 0 then walk(v) end end
  for v = 1, #pen.pos do while head[v] ~= 0 do walk(v) end end
end

-- Coasts, rivers and borders run along hex edges; a "raw" line set is rounded off so no hexagon shows through
local function newRaw() return { id = {}, x = {}, y = {}, nb = {}, n = 0 } end
local function rawVertex(r, x, y)
  x, y = round(x), round(y)
  local key = (x + 2048) * 8192 + y + 2048
  local v = r.id[key]
  if not v then v = r.n + 1; r.n = v; r.id[key] = v; r.x[v], r.y[v], r.nb[v] = x, y, {} end
  return v
end
local function rawSeg(r, x1, y1, x2, y2)
  local a, b = rawVertex(r, x1, y1), rawVertex(r, x2, y2)
  if a == b then return end
  local na = r.nb[a]
  for k = 1, #na do if na[k] == b then return end end
  na[#na + 1] = b; r.nb[b][#r.nb[b] + 1] = a
end
-- `put(x1,y1,x2,y2)` receives the rounded pieces; `wob` is the size of the natural unevenness
local function rounded(r, put, wob, steps)
  steps = steps or 3
  for v = 1, r.n do
    local nb, x, y = r.nb[v], r.x[v], r.y[v]
    if #nb == 2 then
      local ax, ay = (x + r.x[nb[1]]) / 2, (y + r.y[nb[1]]) / 2
      local bx, by = (x + r.x[nb[2]]) / 2, (y + r.y[nb[2]]) / 2
      local lx, ly = ax, ay
      for k = 1, steps do
        local t = k / steps
        local px = (1 - t) * (1 - t) * ax + 2 * t * (1 - t) * x + t * t * bx
        local py = (1 - t) * (1 - t) * ay + 2 * t * (1 - t) * y + t * t * by
        if k < steps and wob > 0 then
          local h = (x * 31 + y * 17 + k * 53) % 7 - 3
          px, py = px + h * wob / 3, py + ((h * 5) % 7 - 3) * wob / 3
        end
        put(lx, ly, px, py); lx, ly = px, py
      end
    else
      for k = 1, #nb do put((x + r.x[nb[k]]) / 2, (y + r.y[nb[k]]) / 2, x, y) end
    end
  end
end

-- The border is one continuous three-pass dash. It never joins a road or a river.
local function border(ax, ay, bx, by, localMap)
  ax, ay, bx, by = round(ax), round(ay), round(bx), round(by)
  local dy = localMap and 1 or 0
  stroke({ax,ay, bx,by, bx+1,by+dy, ax+1,ay+dy, ax,ay+1+dy, bx,by+1+dy})
end
-- Engraved trees: light left side, hatched right side. Two neighbours share one stroke along the ground
local function firPts(pts, x, y, h)
  local w = round(h * 0.42)
  local n = #pts
  local function p(a, b) pts[n + 1], pts[n + 2] = a, b; n = n + 2 end
  p(x - w, y - 3); p(x - round(w * 0.35), y - 3 - fl(h / 3)); p(x - round(w * 0.72), y - 3 - fl(h / 3))
  p(x - round(w * 0.2), y - 3 - fl(h * 0.66)); p(x - round(w * 0.45), y - 3 - fl(h * 0.66)); p(x, y - 3 - h)
  local flip = false
  for yy = 2, h, 2 do
    local tier = yy <= h / 3 and yy / (h / 3) * 0.45 or yy <= h * 0.67 and 0.2 + (yy - h / 3) / (h / 3) * 0.52 or 0.35 + (yy - h * 0.67) / (h / 3) * 0.65
    local a, b = x, x + round(w * tier)
    if flip then a, b = b, a end
    flip = not flip
    p(a, y - 3 - h + yy); p(b, y - 3 - h + yy)
  end
  p(x, y - 3); p(x, y)
end
local function oakPts(pts, x, y, s)
  local n = #pts
  local function p(a, b) pts[n + 1], pts[n + 2] = x + round(a * s), y + round(b * s); n = n + 2 end
  p(-1, 0); p(-1, -5); p(-5, -5); p(-7, -8); p(-5, -11); p(-5, -14); p(-1, -16); p(3, -15); p(6, -12); p(7, -8); p(5, -5); p(1, -5)
  p(5, -6); p(6, -8); p(1, -7); p(6, -10); p(5, -12); p(1, -10); p(1, 0)
end
-- A fir has at most 24 points and an oak 19. Share a short baseline where trees touch.
-- stroke() packs immediately, so both the points and their storage can be reused.
local treePts
local function tree(x, y, h, oak, join)
  if oak then oakPts(treePts, x, y, h / 15) else firPts(treePts, x, y, h) end
  if not join then
    stroke(treePts)
    for i = #treePts, 1, -1 do treePts[i] = nil end
  end
end
local function trees(list)
  local joined = false
  for k,t in ipairs(list) do
    local n = list[k+1]
    joined = not joined and n and not (t[4] and n[4]) and abs(n[1]-t[1]) <= 24 and abs(n[2]-t[2]) <= 5
    tree(t[1], t[2], t[3], t[4], joined)
  end
end

-- A mountain: uneven outline, a broken ridge and hachures running down the dark side.
-- `lim(y)` is the left edge of a nearer mountain
local function mountain(i, x, y, r, wl, wr, lim)
  local function j(k, n) return roll(i, 930 + k + r, n) - 1 end
  local pts = { x - wl, y + r }
  for k = 3, 1, -1 do pts[#pts + 1] = x - round(wl * k / 4) + j(k, 5) - 2; pts[#pts + 1] = y + round(r * k / 4) - j(k + 4, 4) end
  pts[#pts + 1] = x; pts[#pts + 1] = y
  local function edge(yy) return x + (yy - y) * wr / r end
  for k = 1, 4 do
    local yy = y + round(r * k / 4) - (k < 4 and j(k + 8, 4) or 0)
    local xx = round(edge(yy)) + (k < 4 and j(k + 12, 4) - 1 or 0)
    if lim and xx > lim(yy) then break end
    pts[#pts + 1] = xx; pts[#pts + 1] = yy
  end
  -- Retrace the right edge to the summit, then hatch the slope in the same stroke.
  for k = #pts - 3, 9, -2 do
    pts[#pts+1], pts[#pts+2] = pts[k], pts[k+1]
  end
  local flip = false
  local rx = x
  for k = 0, r - 5, 3 do
    if k % 9 == 6 then rx = rx - 2 elseif k > 0 then rx = rx + (k % 2 == 0 and 1 or 2) end
    rx = max(x - 2, min(rx, edge(y + k) - 1))
    local len = k < r * 0.35 and r * 0.62 or (r - k) * (0.55 + j(k, 5) / 10)
    local ex, ey = rx, y + k
    while ey - y - k < len and ey < y + r and not (lim and ex + wr / r * 2 > lim(ey + 2)) do ey = ey + 2; ex = ex + wr / r * 1.7 end
    local a, b, c, d = rx, y + k, ex, ey
    if flip then a, b, c, d = c, d, a, b end
    flip = not flip
    local n = #pts
    pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4] = round(a), round(b), round(c), round(d)
  end
  if #pts > MAX_PTS * 2 then for k = #pts, MAX_PTS * 2 + 1, -1 do pts[k] = nil end end
  stroke(pts)
  -- a spur on the light side
  if r > 26 then
    local sx, sy = x - round(wl * 0.45), y + round(r * 0.55)
    stroke({ x - 3, y + round(r * 0.2), x - 5, y + round(r * 0.38), sx + 3, sy - 2, sx + 2, sy + round(r * 0.2), sx - 3, y + round(r * 0.9), sx + 2, sy + round(r * 0.2), sx + 5, y + round(r * 0.86), sx + 3, sy - 2 })
  end
end

local function at(x, y, pts)
  local out = {}
  for k = 1, #pts, 2 do out[k] = x + pts[k]; out[k + 1] = y + pts[k + 1] end
  stroke(out)
end
-- A rounded hill with hachures under its crest
local function hill(x, y, w, h)
  local pts = {}
  for k = 0, 8 do
    local t = k / 8
    pts[#pts + 1] = x - w + round(2 * w * t); pts[#pts + 1] = y - round(h * math.sin(3.14 * t) * (1.12 - 0.24 * t))
  end
  for k = 7, 3, -1 do
    local t = k / 8
    local cx, cy = x - w + 2 * w * t, y - h * math.sin(3.14 * t) * (1.12 - 0.24 * t)
    local l = h * (0.25 + 0.09 * (k % 3) + 0.05 * k)
    local n = #pts
    pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4], pts[n + 5], pts[n + 6] = round(cx), round(cy), round(cx + 3), round(cy + l), round(cx), round(cy)
  end
  stroke(pts)
end

local Art = {}
function Art.house(x, y, w, h, r, win)
  spent = spent + 1; V.cut(x, y - h, w, h)
  local pts, flip = {}, false
  for k = 0, r do
    local ins = round(k * 0.8)
    local a, b = x - 2 + ins, x + w + 1 - ins
    if flip then a, b = b, a end
    flip = not flip
    local n = #pts
    pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4] = a, y - h - k, b, y - h - k
  end
  stroke(pts)
  local wy = y - fl(h * 0.55)
  stroke({ x, y - h, x, y, x + w - 1, y, x + w - 1, y - h })
  for k = 1, win or 1 do ink(x + round(w * k / ((win or 1) + 1)) - 1, wy - 1, 2, 3) end
end
local TOWNS = S.data({
  v1 = { 39, 42, 'M5M6N6L6M6M;N;L;L<N<N=L=L>K>O>O?K?K@J@JAKAKBIBICQCQBMBMAPAP@M@ 0B0C1C1D/D/E0E0G1G/G/H2H2I3I.I.J.I0I0J1J1K2K/K/L.L3L3M4M+M/M/N0N0O/O/M,M,L ;BDBDCEC:C<C<DFDFEGE<E=E=FHFHG>G>HHH>H>M7MHM;M;N:N:O>O2O2P1P?P?Q@Q3Q3RARAS4S4TBT5T5U5T7T7UCUCV6V6WDW6W6_-_C_-_-V-_1_1^2^ 2^2]1]1[2[2Z1Z1_8_8X8_:_:Z:_<_<X<_>_>]>_@_@Z>Z@Z@X@_B_B^C^C]B]B[C[CZBZBYCYCXBXB_6_6W:W:X:W>W>X>O;O;M7M7G8G8F8G7G7M:M:L;L ;L;K:K:J;J;I:I:M@M@I@MBMBKBMDMDIDMFMFIFMHMHIHM>M>HBHBI ZCeCeDfDYD[D[EgEgFhF[F]F]GiGiH^H^IjI^I^NVNiNcNcObObPgPXPXQWQhQhRiRYRYSjSjTZTZUkU[U[V[U^U^VlVlW]W]XlX]X]`S`l`S`SWS`_`_Y_` _`a`a[a`c`cYc`e`e^e`g`g[e[g[gYg`i`iYi`k`k_l_l^k^k]l]l[k[kZlZlYkYk`]`]XaXaYaXeXeYePcPcNVNVHWHWGWHVHVN`N`J`NbNbMdMdLbLdLdJ dJdNfNfJfNhNhMiMiLhLhKiKiJhJhN^N^IbIbJ kCkDlDlEjEjFkFkGlGlHmHkHlHlImIlIlKkKkLmLmMoMkMkO JEJQPQPPNPNOPOPNNNNMPMPLNLNKPKPJNJNIPIPHNHNGPGPFNFNEPE YJZJZKYKYLZL JTKTKUMUMVNVLVMVMWNWNXOXMXMYOYNYNZMZM[N[L[L]M]H]J]J^K^K_J_J`K`K]J]J[I[ rVtVtWuWsWtWtXuXuYtYtZuZu[s[s]t]o]q]q^r^r_q_q`r` WYXYXZWZW[X[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd', 'L4+.K:-./@f..Fh.+Lm.-Rq.-Xq.-_n.' },
  v2 = { 39, 42, 'E?G?G@E@EAGAGBEBECHC@C@D?DIDIEJEAEAFKFKGLGBGCGCHLHIHIICICNFN<N<H=H=G=H<H<NENEJENCNCIGIGJGIIIIJVJVKWKJKKKKLWLWMXMLMLNYNYO YOZOMONONQ[QNQNVHVKVKWMWMXLXLYMYMZLZL[M[M]K]K^L^G^I^I_J_J`I`IaJaJ^K^K]L]LVNVNQPQPWOWWWSWSXPXPYQYQZPZP[Q[Q]P]P^Q^Q_P_P`O` O`R`RaOaObRbR`Q`QWRWRTRWTWTRTWVWVVVWPWPQRQRRRQVQVRVQXQXTVTXTXVXQZQZS[S[T[SZSZPPP _BhBhCiC^C`C`DjDjEkE`EaEaFlFlGbGbHmHbHbMZMlMhMhNfNfOhOhPfPfQkQ^Q^R]RlRlSmS_S_TnTnU`U`VoVaVaWaVcVcWpWpXbXbYqYbYbaXapaXaXX XXXa]a]`^`^_]_]^^^^]]]]adadZdafaf]fahahZhajaj_jalal]j]l]lZlananZnapapZpababYfYfZfYjYjZjQhQhMZMZG[G[F[GZGZMdMdIdMfMfKfMhM hMhIhMjMjIjMlMlIlMbMbHfHfI TCTDUDUESESFTFTGUGUHVHSH 0D4D4E5E3E4E4F5F5G4G4H5H5I4I4J5J3J3K4K/K1K1L2L2M1M1N2N ^I_I_J^J^K_K ?J@J@K?K?L@L 3P>P>Q?Q2Q4Q4R@R@SAS4S5S5TATAUBU5U6U6V6U8U8VCVCW7W7XDX7X7`.`C`.`.W.`2`2_3_3^2^2]3]3[2[2`9`9Y9`;`;[;`=`=Y=`?`?Y?`A`AYA`C` C`CYC`7`7X;X;Y FPFU IRKRKSISJSJT 0e4e 9e=e BeFe KeOe TeXe ^ebe geke', 'E:+.0@d./Fg.1Ld..Rk..Xl.._k.0ed,' },
  v3 = { 39, 42, 'k4k5l5j5j6l6l7i7i8k8k9h9h:g:j:i:i;g;g<f<i<h<h=c=c>f>f?a?a@g@gAaAaBgBgCiC`C`DbDbE_E_FaFaG^G^H]HaHaI]I]J[JaJ^J^K[K[L^L]L]M ]M]J`J`KaKaL`L`P`CdCdDkDkEmEdEdFgFgGdGdHgHgIhIdIdJhJhKdKdLhLhMdMdNhNhOdOdPhPhQiQaQdQdEiEiFoFoGpGkGmGmHpHoHoIoFmFmEkEkDiD iDiCgCg@f@f=h=h>h=d=d< X8X9Z9Z:]:W:X:X;_;_<a<Z<]<]=a=`=`>_> 6@6A7A7B5B5C6C6E7E5E5F8F8G9G4G4H4G6G6H7H7I8I5I5J4J8J8K1K5K5L6L6M5M5K2K2J HCQCQDRDGDIDIESESFTFIFJFJGUGUHKHKIVIKIKNDNUNDNDHEHEGEHDHDNMNMJMNONOLONQNQJQNSNSJSNUNUJUNKNKIOIOJ =E=F>F<F<G=G=I>I<I<J?J>J>K=K=L<L?L?M@M9M9N:N:O9O9P=P1P1Q0Q>Q>R?R2R2S@S@T3T3UAU4U4V4U6U6VBVBW5W5XBX5X5`,`B`,`,W,`0`0_1_1^ 1^0^0]1]1[0[0`7`7Y7`9`9[9`;`;Y;`=`=^=`?`?[=[?[?Y?`A`A_B_B^A^A]B]B[A[AZBZBYAYA`5`5X9X9Y9X=X=Y=P:P:M<M<N=N=M:M:L9L GJHJHKGKGLHL QP^P^Q_QPQRQRR`R`SaSRSSSSTaTaUbUSUTUTVTUVUVVcVcWUWUXdXUXU`L`c`L`L^L`W`WYW`Y`Y[Y`[`[Y[`^`^^^````[^[`[`Y``b`b_c_c^b^b]c]c[ c[b[bZcZcYbYb`U`UXYXYYYX^X^Y mTnTnUpUpVqVoVpVpWqWqXrXpXpYrYqYqZpZp[q[o[o]p]k]m]m^n^n_m_m`n`n]m]m[l[ HWJWJXKXIXJXJYKYKZJZJ[K[K]I]I^J^E^G^G_H_H`G`GaHa PYQYQZPZP[Q[ 0d4d 9d=d BdFd KdOd TdXd ^dbd gdkd', 'X4<.W:;.5@a.1Fh.0Lb.,Rn.,Xo.,_k.' },
  t1 = { 39, 42, 'V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@n@nAoAcAdAdBoBoCpCeCeDqDqEfEfFrFqFqGpGqGqIdIeIeJpJpKqKfKfLrLrMsMgMhMhOtOhOhRhOjOjPlPlQjQjRlRkRkSjSjTnTbTbUaUoUoVpVcVcW cWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rc rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOnOnRnOpOpPpOrOrPsPsQrQrRsRpRrRrSsSsTrTrUsUsVrVrNsNjNjOhOhHbHoHcHcGbG .B.C-C-D bBbCaCaD AECECFBF `E`K KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q `N`T 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP cPePeQcQdQdR [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_', 'T4..B:B.,@n.,Fo.2Lk.-Ro.)Xt.)_s.' },
  t2 = { 39, 42, 'G=Q=Q>F>F?E?Q?E?EFE?K?K@Q@N@NAKAKBJBNBNCQCKCKDJDQDQEJEJFGFQFHFHEGEHEHCICGCGBHBHFJFJDKDKCPCPBQBQAPA Y?d?d@e@Y@Z@ZAeAeBfB[B[CgCgD]D]EgE]E]K_KVKVDVK_K_F_K]K]EaEaF 6@?@?A@A6A7A7B@B@CAC8C8DBDBE9E9FCF=F=G=F?F?K@K XAXBWBWC 5B5C4C4D kBqBqCrCjCjDjClClDsDlDlElDnDnEtEtFnFpFpGuGqGqHqGsGsHtHtIsIsJtJtKsKsLtLpLqLqJ .C0C0D1D/D0D0E1E1F0F0H/H;H/H/I+I-I-J.J-J-K-I/I/H1H1I=I<I<J2J3J3K=K=L>L3L4L4M?M5M5O@O5O5V6V-V-N-V5V5O7O7U7O9O9P9O;O;R;O=O =O=P=O?O?R=R?R?N7N XFZFZGXGYGYH GHPHPIGIGJPJ cHnHnIbIbJaJnJaJaRaJjJjKnKkKkLjLjMkMkNjNnNnOjOjPnPkPkQjQjRnRnSjSjTnTnUjUjVnVmVmWjWkWkXlXlRmRmQnQnRkRkNmNmMnMnLmL EKELCLTLTMVMAMBMBNUNBNBPAPEPEQAQARERCRCSASATET:T:U9UFUFVGV;V;WHWHXIX<X=X=YIY>Y>[I[>[>c5cJc5c5Z6Z6Y6Z5Z5c9c9b:b:a9a9`:`:_ :_9_9c@c@]@cBcB_BcDcD]DcFcFaFcHcH_F_H_H]HcJcJ_Jc>c>[B[B]B[F[F]FZIZ@Z@[>[>TATAPBPBNUNUWRWSWSPSWUWUMTMTLRLRK cMdMdNcN fMgMgNfN 0P2P2Q0Q1Q1R HPIPIQHQHRIRISHSHTITIUHUIUIV LPLV OPPPPQOQORPRPSOSOTPTPUOUPUPV cQdQdRcR fQgQgRfR YTeTeUfUXUZUZVgVgWhWZW[W[XiXiYjY]Y^Y^[k[^[^cTcjcTcTZUZUYUZTZTcXcXbYbYaXaX`Y`Y_X_Xc`c`]`cbcb_bcdcd]dcfcfafchch_f_h_h]hcjc jcj]jc^c^[b[b]b[f[f]fZjZ`Z pWtWtXuXsXtXtYuYuZtZt[u[u]t]t^u^s^s_t_o_q_q`r`raqaqbrb OXQXQYRYPYQYQZRZR[Q[Q]R]R^P^P_Q_L_N_N`O`OaNaNbOb 0f4f 9f=f BfFf KfOf TfXf ^fbf gfkf', 'E:G..@o.+Fs.-Lp.-Rp.5Xi.5_h.0ed,' },
  t3 = { 39, 42, 'v3v4u4u5v5v8u8v8v; V4W4W5V5V6U6X6X7U7U9T9T:U:U;S;Z;Z<S<S=R=[=[>R>R=S=S;W;W:Y:Y9W9W8X8 r5s5r5r7t7p7p8q8p8p9o9p9p;q;q<u<r<r=p=q=q@r@rAqAqBrBrCqCqDrDrEqEqFrFrGqGqHrHrIqIqJrJrKqKqLrLpLpMrMrNnNnOsO_O_U_OjOjPkPkQ kQlQiQiRlRkRkSjSjTnTbTbUaUoUoVpVcVcWqWqXrXdXeXeYsYfYf[t[f[fc]csc]c]b]cacabbbbaaaa`b`b_a_achch]hcjcj_jclcl]lcncnancpcp_n_ n_p_p]pcrcrbsbsarar`s`s_r_r^s^s]r]rcfcf[j[j]j[n[n]nZsZhZh[f[fTjTjOsOsWsOdOdN_N_M`M_M_KaKaLbLbMcMbMbLaLaK_K_J_OfOfNhNgNgM gMfMfKhKhLhKfKfJfOjOjNlNlMjMjLlLlKkKkJlJjJjIlIlHjHjGlGlFjFjElElDjDjClClBjBjAlAl@n@j@n@nAn@l@l?k?k>j>j=k=k<m<m=n=n>o>m>m; m;l;m;m:n: B>K>K?L?B?C?C@L@LAMADADBNBNCECEDJDEDEJGJGEGJEJEDIDIEICNCND /@8@8A9A/A0A0B9B9C:C1C1D;D;E2E2F5F2F2K,K,E,K2K2F4F4H A@AA@A@B S@SBTBTCSCSD V@Z@ZAXAYAYBZBZCYCYDZDXDXEZEZFXFXGZGZHXHXIZIZJXJXKZKZLXLXMZMZNXNXOZO c@h@hAcAdAdBhBhCeCeDhDhEfEfFhFfFfGfFhFhG .B.C-C-D bBbCaCaD AECECFBF KFVFVGJGJHIHVHIHIRIHRHRIVISISJRJRKSKSLRLVLVMRMRNVNSNSORORPVPVQRQRRVRVSUSUTVTVUGUHUHVTVTWUWIWIXVXVYJYKYK[U[K[KcCcWcCcCZCc CcMcM]McOcO_OcQcQ]QcScSaScUcU_S_U_UcWcWbWcKcK[O[O]O[S[S]SZUZMZM[K[KUVUVVVUSUSTGTGUUUUOVOVPSPSLULUKVKVJUJ .G0G0H.H/H/I 6GAGAHBH6H7H7IBIBJCJ8J8KDKDLEL9L:L:NFN:N:R:N<N<T<N>N>O>N@N@U=UEU>U>Q>UBUBSBUDUDTETESDSDREREQBQDQDPEPEODODU@U@NBNBOBMEM<M KKLKLLKL NKOKOLNL 2M2Q 5O7O7P5P5Q7Q7R5R5S9S.S.T-T:T:U;U/U/V<V<W=W0W1W1X>X2X2Z?Z2Z2b)b>b)b)Y*Y*X*Y)Y)b-b-a.a.`-`-_._.^-^-b4b4[4b6b6^6b8b8[8b:b:` :`:b<b<^:^<^<[<b>b>[>b2b2Z6Z6[6Z:Z:[:Y>Y4Y KOLOLPKP NOOOOPNP aRdRaRaS nRqRqSpS [Z]Z][[[][]]^]^^]^]_Z_Z`]`W`Y`YaZaZbYbYcZc F]H]H^F^G^G_', 'v.).T4J.B:].,@o.,Fo.2Lj.-Ro.)Xt.)_s.' },
  c1 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0_2P2P9L9L>R>R=R>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8 E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(..<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  c2 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_DZDZEYEYD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._. _.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(I.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  c3 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>Q>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P+_+_,Y,Y-Z-Z.Y.Y/_/_0Y0Y1]1Z1Z2Y2Y3_3_4Y4Y5]5Z5Z6Y6Y7_7_8Y8Y9_9Z9Z:Y:Y;_;_<Y<Y=_=Z=Z>Y>Y?Z?Z@Y@_@_AYA YAYBZBZCYCYD_D_EYEYF]FZFZGYGYH_H_IYIYH]H]G]H_H_F_HZHZD]D]C_C]C]B]C_C_B_DZDZ@]@]?_?]?]>]?_?_>_@Z@Z;];]:];_;_:_;Z;Z7]7]6]7 ]7_7_5_7Z7Z3]3]2]3_3_1_3Z3Z/]/]._.].]-]._._-_/Z/Z*_*Q*R*R)_)X)X(R(R+P+P9L9L>I>I<G<G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3 G3G2G3I3I2 R.S.S/R/ U.V.V/U/ R2S2S3R3 U2V2V3U3 >3?3?4>4 A3B3B4A4 f4q4q5s5d5d6c6r6c6cIc6l6l7o7n7n8l8l9p9m9m:l:l;k;l;l=m=m>q>q?l?m?mBqBqCmCmDqDoDoEmEmFqFqGmGmHnHnImIsInInJmJmKnKnLmLmMnMnN nNlNlOnOnPjPjQoQZQZSZQoQoRsRsSuSoSoTrTrUpUpVrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pdrdr`rdtdtcucubtbtaua uau`t`t_u_u^t^tdndn]r]r^rSuSuNvNqNqQqNsNsOsMqMvMuMuLqLqKtKtJqJqNuNuSsSsQsRoRoQ`Q`PZPZO[OZOZM]M]N^N^O_O^O^N]N]MZMZLZQbQbP bPdPcPcObObMdMdNdMbMbLbQfQfPhPhOfOfNhNhMgMgLhLfLfKhKhJfJfIhIhHfHfGhGhFfFfEhEhDfDfChChBiBfBfAeAiAgAg@f@f?g?g>i>e>i>i?j?j@ j@k@i@i>f>f=e=e>h>h=i=i<j<i<i>g>gQjQjPlPlNmNmFqFqEqFoFo@oBqBq@qBmBm=l=l6q6q7r7r9v9r9r:q:r:r=r5s5s4v4 R6R7S7R7R8 U6V6V7U7U8 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 e9f9f:e: h9i9i:h: R:R;S;R;R< U:U;V;U;U< >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= >?>@?@>@>A A?A@B@A@AA U?V?V@U@ .@/@/A.A 1@2@2A1A JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU UCVCVDUD .D.E/E.E.F 1D2D2E1E1F ADBDBEAE 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK UGVGVHUH .H.I/I.I.J 1H1I2I1I1J 6L7L7M6M 9L:L:M9M 9P:P:Q9Q gThThUgU jTmTkTkUjU VUbUbVcVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f] f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(I.<.K.,4s.,:o.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  c4 = { 39, 42, '@(@+>+C+C,>,>-C-C.>.I.I/=/=0<0I0<0<E<0D0D1I1E1E2D2D3E3E4D4I4I5D5D6G6E6E7D7D8I8I9D9D:G:E:E;D;D<I<I=D=D>S>E>E?D?D@R@RADADB DBGBEBECDCDDEDEEDEHEHFEFEIHIHJEJEKHKHHGHGGGIEIEEGEGDHDGDGCGEEEE@G@G?G@J@J?Q?Q@E@E>K>K=L=L<K<K;L;L9P9P:N:N;P;P<N<N=P=P9N9 N9N8M8M7N7N6M6M9P9P2_2_3Y3Y4Z4Z5Y5Y6_6_7Y7Y8]8Z8Z9Y9Y:_:_;Y;Y<]<Z<Z=Y=Y>_>_?Y?Y@_@Z@ZAYAYB_B_CYCYD_DZDZEYEYB]B]A]B_B_A_B _BZBZ>]>]=]>_>_<_>Z>Z:]:]9]:_:_8_:Z:Z6]6]5_5]5]4]5_5_4_6Z6Z1_1Q1S1S0_0U0U+W+W*U*Z*Z)[)U)U(W(W+U+U2P2P9L9L>R>R=R>I>I<G<G; G;G<I<I:I<E<E8G8G7G8I8I6I8E8E4G4G3I3G3G2G3I3I2 >3?3?4>4 A3B3B4A4 f4q4q5d5d6c6q6c6cEc6l6l7q7m7m8l8l9m9m:l:q:q;l;l<o<m<m=l=l>q>q?l?l@o@m@mAlAlBqBqClClDqDmDmElElFqFqGlGlHlFoFoEoFqFqEqFmFmB mBoBoAoBqBq@qBmBm>o>o=o>q>q<q>m>m:o:o9q9o9o8o9q9q8 R5S5S6R6 U5V5V6U6 .78788-8-9,989,9,M,9494:8:5:5;4;4<5<5=4=8=8>4>4?8?5?5@4@4A8A8B4B4C8C5C5D4D4E6E4E4F4C7C7D8D8@7@7A5A5=7=7<8<8;7; >7?7?8>8 A7B7B8A8 R9S9S:R: U9V9V:U: e9f9f:e: h9i9i:h: >;><?<><>= A;B;B<A<A= .</</=.= 1<2<2=1= U=V=V>U>U? e=f=f>e> h=i=i>h> >?>@?@>@>A A?A@B@A@AA .@/@/A.A 1@2@2A1A UAUBVBUBUC eAeBfBeBeC hAiAiBhBhC JCJEKEKFJFJT MCQCQDODPDPEQEQFPFPGQGOGOHQHMHOHOIQIQJOJOKQKQLOLOMQMQNONOOQOQPOPOQQQQROROSQSQTOTOUQU .D.E/E.E.F 1D2D2E1E1F ADBDBEAE UFVFVGUG 7GCGCH5H5I4ICI4I4P3P7P7Q3Q3R5R5S3S3T7T-T-U8U8V.V/V/W9W9X:X/X0X0Y;Y1Y1[<[1[1c)c;c)c)Z)c3c3]3c5c5_5c7c7]7c9c9a9c;c;_9_;_;] ;];c1c1[5[5]5[9[9]9Z;Z3Z3[1[1T3T3P4P4I>I>JCJ?J?K>K>L?L<L<MCMCN>N>OAO?O?P<P<QCQCR>R>SCSASAT>T>U@U?U?V>V>W>QAQAPAQCQCOCQ?Q ?Q?MAMALCLALAKALCLCK [GiGiHYHYIXIiIXIXSXIdIdJiJeJeKdKdLeLeMdMiMiNdNdOgOeOePdPdQiQiRdRdSgSeSeTdTdUiUiVVVWVWWcWcXdXXXXYeYaYaZYZZZZ]`]Z]ZdRdfdRd RdR[RdUdUcWcWbUbUaWaW`V`Vd]d]^]d_d_`_dadabadcdccfcecebdbdacafaf`g`e`g`g]f]f[e[f[f]g]g`f`faeaedZdZ]_]_^_[`[][]]Z]ZVeVeWiW iWiXfXgXgYhYhVbVbUVUVVdVdUgUgTgUiUiSiUeUeQgQgPgQiQiOiQeQeMgMgLiLgLgKgLiLiK .H.I/I.I.J 1H1I2I1I1J mIsIsJtJmJnJnKtKnKnLnKpKpLuLuMvMoMoNvNoNoOkOkPoPkPkSuSrSrTpTpUrUrVlVlWkWsWsXtXkXmXmYtYtZuZmZnZn[v[v]n]ndidudidi[idpdp^pd pdrdr`rdtdtcucubtbtauau`t`t_u_u^t^tdndn]r]r^rRsRoRoQoRqRqOqRsRsQsSuSuOuSkSkPmPmQmOkOkMkOoOoNsNsO 6L7L7M6M 9L:L:M9M ZL[L[MZM ^L_L_M^M aLbLbMaM 9P:P:Q9Q ZP[P[QZQ ^P_P_Q^Q aPbPbQaQ BVMVMWAWAX@XMX@X@d@XIXIYMYJYJZIZI[J[J]I]M]M^I^I_M_J_J`I`IaMaMbIbIcMcLcLdIdIaLaL`M`MaJaJ]L]L[M[MZLZ B[C[C]B] E[F[F]E] ,].].^,^-^-_ k^l^l_k_k`l` B`C`CaBa E`F`FaEa', '>(F.<.K.,4n.,:n.,@n.,Fq.,Ls.-Rq.)Xv.)_u.' },
  gh = { 39, 42, 'I<I=H=H?G?G@F@FAGAFAFS NANBOBMBOBOEPEPFOFPFPHQHQIRIPIPJQJQS .F.Q 3F3G2G2H1H1I TFUFTFTHVHUHUITITJSJTJTR jFjGiGjGjHkHkIlIlJkJlJlQ JHKHKIJIJJKJKKJK bHcHbHbIaIaJ`J`KaK_K_L`L_L_Q 7K9K9M:M:N9N:N:Q 2L3L3M2M2N3N3O2O dMeMeNdNdOeOePdP ?PBPAPAQ@Q 9T9U8U8V9V8V8W7W7X6X6Y7Y6Y6a VTVa fUfa ^V_V_W`W]W]XZXZYZX]X]W`W`XaXaYbYbZcZ AWAXBX?X?Y<Y<Z=Z;Z;[<[<];];^<^<Y?Y?XBXBYCYCZEZE[F[D[E[E]F]Fa ]Z^Z^[][]]^]^^]^ ._1_0_0`/` N`Q`P`PaOa k`n`m`mala 2e5e >eAe JeMe VeYe cefe', 'G:+.F@3..Fg..Lg.7RW.6XX.._i.2e],' },
  mh = { 5, 5, '-(-).),),*+*/*/+0+*+*,),1,1-)-)11110-0-/1/1.-.', '' },
  mt = { 8, 7, '2)3)3*4*1*1+0+5+5,0,0-5-5.0.0/1/10)0)181)1)4*4*5)58584,4,38382,2,5*5*4)4)13130505/4/411110.0./*/+/+.-.,.,-', '' },
  mc = { 10, 9, '2(2,5,/,/-5-/-//2/2050/0/25253/3/55556/6/85859/9/:5:5828272848475758/8/525242545445455/5/222212242415152/2/0404/5/5.4.40 40202. 7/</<07072<2<37375<5<67678<8<9797:<:<8:8:7:8<8<7<87875:5:4:5<5<4<57572:2:1:2<2<1 (1-1-2(2(4-4-5(5(7-7+7+8(8(:-:+:+9+:-:-8-:(:(7+7+6+7-7-6-7(7(4+4+3+4-4-3', '' },
})
-- Decode the original woodcut directly into the frame. No second copy of its lines in the map.
local function townPic(g, d, x, y)
  local function num(b) return b - (b > 92 and 41 or 40) end
  for k = 1, #d[4], 4 do
    local p, q, w, h = d[4]:byte(k, k + 3)
    local l = x + num(p) - d[1]
    local r = min(480, l + num(w)); l = max(0, l)
    if r > l then rect(l, y + num(q) - d[2], r - l, num(h), 0, g) end
  end
  for w in d[3]:gmatch('%S+') do
    local t = { w:byte(1, -1) }
    for k = 1, #t, 2 do t[k], t[k + 1] = clamp(num(t[k]) - d[1] + x, 0, 479), num(t[k + 1]) - d[2] + y end
    stroke(t, g)
  end
end
-- Grass is a single stroke, two pointed blades and two side stems. Only store its origin.
local function grass(x, y)
  if y >= YA + 5 and y <= YB - 2 then
    rec[#rec+1] = x * 1024 + y
    spent = spent + 1
  end
end
local function drawGrass(g, pos)
  local x,y = pos // 1024, pos % 1024
  local lean = x % 4 - 2 -- keeps the same shape as the map pans by 40 or 80 pixels
  traceLine(g, {x-5,y-3, x-2,y+2, x-2+lean,y-5, x,y+2, x+2+lean,y-4, x+2,y+2, x+5,y-3})
end
-- Relief and nature. `busy` = a road crosses the hex, so its middle stays free
local function drawNature(i, x, y, busy)
  local wi = W(i)
  local function r(k, n) return roll(i, 900 + k, n) - 1 end
  if wi == 0 then
    local a, b = r(1, 24) - 12, r(2, 16) - 8
    at(x + a, y - 14 + b, { -12,1, -8,-1, -4,1, 0,-1, 4,1, 8,-1, 12,1 }); at(x - a, y + 12 + b, { -8,1, -4,-1, 0,1, 4,-1, 8,1 })
    if roll(i, 71, 30) == 1 then
      at(x, y - 4, { -13,4, 14,3, 10,10, -9,10, -13,4, 0,4, 0,-17, 10,-2, 1,-2, 1,-15, 0,-17, -8,0, -1,0 })
      at(x, y - 4, { -9,6, 10,6, 9,8, -8,8 })
    end
    return
  elseif wi then
    for k = -2, 2 do local l = 24 - math.abs(k) * 5 + r(k + 5, 6); at(x + r(k + 9, 8) - 4, y + k * 8, { -l,0, l,0 }) end
    if ice(i) then at(x, y, { -8,-8, 8,8, 0,0, 8,-8, -8,8, 0,0, 0,-11, 0,11, 0,0, -11,0, 11,0 }) end
    return
  end
  local relief, biome = T(i), B(i)
  local cold = Z(i) == 1
  if busy then
    if relief == 3 then mountain(i, x - 20, y - 30, 20, 13, 13); mountain(i, x + 21, y + 4, 19, 13, 13)
    elseif biome == 1 then
      trees({ { x - 27, y - 8, 14, not cold and r(1, 3) == 0 }, { x - 14, y - 19, 14 }, { x + 14, y - 18, 15 }, { x + 27, y - 8, 13, not cold and r(2, 3) == 0 }, { x - 24, y + 22, 14 }, { x + 23, y + 23, 14 } })
    elseif relief == 2 then hill(x - 18, y - 12, 13, 9); hill(x + 18, y + 20, 13, 8)
    elseif biome == 2 then at(x, y, { -34,-12, -18,-21, -14,-18, -30,-9, -26,-6, -10,-15 }); at(x, y, { 10,22, 26,13, 30,16, 14,25, 10,22 })
    elseif biome == 3 then trees({ { x - 20, y - 12, 13, true }, { x + 22, y + 22, 13, true } }) end
    return
  end
  if relief == 3 then
    local f = r(3, 3)
    if f == 0 then
      local mx, my = x + 18, y - 8
      mountain(i, x - 9, y - 38, 48, 24, 25, function(yy) return yy < my and 999 or mx - (yy - my) * 15 / 30 end)
      mountain(i, mx, my, 30, 15, 17)
    elseif f == 1 then
      local mx, my = x - 14, y - 14
      mountain(i, mx, my, 36, 20, 20)
      mountain(i, x + 14, y - 34, 30, 13, 18)
      stroke({ x + 8, y + 4, x + 14, y - 2, x + 20, y + 5, x + 28, y + 14, x + 20, y + 7, x + 23, y + 14, x + 16, y + 3, x + 17, y + 12 })
    else
      mountain(i, x, y - 40, 34, 18, 20)
      mountain(i, x - 19, y - 2, 26, 15, 14); mountain(i, x + 18, y, 25, 14, 15)
    end
    if biome == 1 then trees({ { x - 6, y + 29, 12 }, { x + 5, y + 33, 12 }, { x + 30, y + 22, 11 } }) end
  elseif biome == 1 then
    local list = {}
    local rows = relief == 2 and { { -12, 2, 24 }, { 4, 4, 18 }, { 19, 4, 18 }, { 33, 2, 18 } } or { { -24, 2, 18 }, { -9, 4, 18 }, { 6, 4, 18 }, { 20, 4, 18 }, { 33, 2, 18 } }
    if relief == 2 then hill(x - 12, y - 20, 18, 12); hill(x + 17, y - 16, 15, 10) end
    for q, rw in ipairs(rows) do
      for k = 1, rw[2] do
        local tx = x + (k - (rw[2] + 1) / 2) * rw[3] + (q % 2 == 0 and 4 or -4) + r(q * 7 + k, 5) - 2
        list[#list + 1] = { round(tx), y + rw[1] + r(q * 5 + k, 5) - 2, 13 + r(q * 3 + k, 4), not cold and r(q * 11 + k, 4) == 0 }
      end
    end
    trees(list)
  elseif relief == 2 then
    hill(x + 4, y - 12, 22, 13); hill(x - 16, y + 8, 19, 12)
    hill(x + 18, y + 12, 18, 11)
    if biome == 3 then trees({ { x - 4, y + 27, 12, true }, { x - 28, y - 8, 12, true } })
    elseif biome == 2 then at(x, y, { -18,20, 12,20, 8,23, -14,23, -10,26, 6,26 }) end
  elseif biome == 2 then
    -- patchwork of fields: every parcel is ploughed its own way
    local function parcel(ox, oy, w, h, dir, step)
      local pts, flip = {}, false
      local function q(u, v) return round(x + ox + u + v * 0.45), round(y + oy + v - u * 0.22) end
      local function p(u, v) local a, b = q(u, v); pts[#pts + 1] = a; pts[#pts + 1] = b end
      p(0, 0); p(w, 0); p(w, h); p(0, h); p(0, 0)
      for k = step, (dir and w or h) - 1, step do
        local a, b = dir and k or 0, dir and 0 or k
        local c, d = dir and k or w, dir and h or k
        if flip then a, b, c, d = c, d, a, b end
        flip = not flip
        p(a, b); p(c, d)
      end
      stroke(pts)
    end
    local f = r(4, 2) == 0
    parcel(-34, -12, 26, 17, f, 4); parcel(-4, -20, 30, 18, not f, 3); parcel(-24, 10, 22, 17, not f, 99); parcel(3, 3, 25, 18, f, 5)
    if r(5, 3) == 0 then Art.house(x - 18, y + 20, 10, 6, 5) else trees({ { x - 14, y + 24, 12, true }, { x - 33, y + 8, 11, true } }) end
  elseif biome == 3 then
    grass(x - 24 + r(0,7) - 3, y - 10 + r(6,6) - 3)
    grass(x + 24 + r(2,7) - 3, y - 6 + r(8,6) - 3)
    grass(x + 15 + r(4,7) - 3, y + 18 + r(10,6) - 3)
    grass(x + 4 + r(1,7) - 3, y - 20 + r(7,6) - 3)
    grass(x - 10 + r(3,7) - 3, y + 12 + r(9,6) - 3)
    if r(8, 3) > 0 then
      tree(x - 18, y + 26, 13, true)
      tree(x + 3, y + 2, 14, true)
    end
  elseif biome == 4 then
    for k = 0, 2 do
      local dx, dy = x + ({ -8, 8, -10 })[k + 1], y + ({ -16, 2, 20 })[k + 1]
      at(dx, dy, { -24,5, -14,-1, -5,-5, 2,-4, 5,1, 12,4, 22,5, 12,4, 5,1, 9,-2, 2,-4, 6,-4, -5,-5, 0,-1, -1,3, 5,1 })
    end
  else
    for k = 0, 3 do
      local dx, dy, s = x + ({ -18, 12, -6, 22 })[k + 1], y + ({ -6, -14, 20, 14 })[k + 1], 1 + r(k + 3, 2) * 0.3
      local pts = {}
      for _, v in ipairs({ -10,4, -8,-4, -2,-9, 5,-7, 9,-1, 10,4, -10,4, 2,4, 1,-2, -2,-9, 1,-2, 5,-7, 4,0, 7,-4, 6,2, 9,-1, 8,4 }) do pts[#pts + 1] = round(v * s) end
      at(dx, dy, pts)
    end
  end
end
-- Roads and railways run from edge to edge through the middle of a hex, rounded off; towns keep their square free
local function hexPaths(list, x, y, town)
  local out = {}
  if town then
    for k = 1, #list do local a, b = list[k][1], list[k][2]; out[k] = { { a, b }, { a + (x - a) * 0.3, b + (y - b) * 0.3 } } end
    return out
  end
  local function bend(p, q)
    local pts = {}
    for k = 0, 4 do
      local t = k / 4
      pts[k + 1] = { (1 - t) ^ 2 * p[1] + 2 * t * (1 - t) * x + t * t * q[1], (1 - t) ^ 2 * p[2] + 2 * t * (1 - t) * y + t * t * q[2] }
    end
    return pts
  end
  if #list == 1 then return { { list[1], { x, y } } } end
  out[1] = bend(list[1], list[2])
  local mid = out[1][3]
  for k = 3, #list do out[k - 1] = { list[k], mid } end
  return out
end
local function offset(pts, o)
  local out = {}
  for k = 1, #pts do
    local a, b = pts[max(1, k - 1)], pts[min(#pts, k + 1)]
    local ux, uy = b[1] - a[1], b[2] - a[2]
    local len = max(0.1, (ux * ux + uy * uy) ^ 0.5)
    out[#out + 1] = pts[k][1] - uy / len * o; out[#out + 1] = pts[k][2] + ux / len * o
  end
  return out
end
-- A track and its sleepers share one continuous stroke. Split only between sleepers.
local function track(pts)
  local out, left = {round(pts[1]), round(pts[2])}, 3
  for k = 1, #pts - 3, 2 do
    local ax, ay, dx, dy = pts[k], pts[k+1], pts[k+2]-pts[k], pts[k+3]-pts[k+1]
    local len = (dx*dx + dy*dy)^0.5
    while left < len do
      local a, b = ax + dx*left/len, ay + dy*left/len
      local nx, ny = -dy*3/len, dx*3/len
      local n = #out
      out[n+1], out[n+2] = round(a), round(b)
      out[n+3], out[n+4] = round(a+nx), round(b+ny)
      out[n+5], out[n+6] = round(a-nx), round(b-ny)
      out[n+7], out[n+8] = round(a), round(b)
      if #out > (MAX_PTS-4)*2 then stroke(out); out = {round(a),round(b)} end
      left = left + 6
    end
    left = left - len
  end
  out[#out+1], out[#out+2] = round(pts[#pts-1]), round(pts[#pts])
  stroke(out)
end

local PIC = S.data({
  map = { 24, 24, '!U@UDTGRJPMMPJRGTDU@U<U9T6R3P0M.K,G+D+@+<,9.503305.9,<+@+D+G,J.M0P3R6T9U<U@ #S@SCRFPJOLLOJPFRCS@S=S:R7P4O1L0J.F-C-@-=.:06144160:.=-@-C-F.I0L1O4P7R:S=S@ P@PCOENHLJJLHNEOCP@P=P;O8N6L4J2H1E0C0@0=1;28466482;1=0@0C0E1H2J4L6N8O;P=P@ !@(C;L4E=X@ECLLCE@X=E4L;C(@;=44=; #@/@@== #Q@@@C= #@Q@@CC #/@@@=C !C@CBBC@C>C=B=@=>>=@=B=C>C@ #A@@A@A?@@?@?A@' },
  place = { 24, 24, '!)T)R,R,F)F2=;F8F8R;R;:9:>1@)B1G:E:ERHRH=L=L7O7O2P2P7S7S=V=VRXRXT #/H5H5R/R !1R1M3M3R -D7D #C=C>B@@@>@=>===<>:@:B:C<C= @;@=B= #?HAHAR?R #J@S@SBJBJFSFSHJHJLSLSNJN !M?N?NOMO !Q?R?ROQO -VSV' },
  hero = { 24, 24, '!T@TDSHQLOOMRJTGVCW@W=W9V6T3R1O/L-H,D,@,<-8/4113.6,9*=)@)C)G*J,M.O1Q5S8T<T@ #R@RDQGPJNMLPIRFTCU@U=U:T7R4P2M0K/G.D.@.</90523407.:,=+@+C+F,I.L0N3P6Q9R<R@ P@PCOFNJLLJOHPERCS@S=S;R8P6O4L2J1F0C0@0=1:26446180;.=-@-C-E.H0J1L4N7O:P=P@ !4O7L=J=F8F7E8B6A6@9<98H8I=FCEGIKMNHR@T9S !28967/@.H/G6M8M929 #:5F5F6:6 #=GBIFF@P !<HAK?L #C>F=E@CA #:<;<;=:=' },
  lady = { 22, 24, '=(>(>)C)8)8*:*6*6+7+4+4,5,3,3-4-2-2.1.1/0/00/0/101/1/2.2.4-4-6,6,7-7,7,9+9+:,:,;+;+?*?*@+@+D,D,E+E+F,F,H-H-I,I-I-K.K.L-L -L.L.M/M/N0N0O/O0O0P1P1Q2Q1Q1P0P0N/N/M.M.K-K-H,H,D+D+9,9,6-6-4.4.2/2/0000/1/1.2.2-3-3,4,4+6+6*8*8)A)A*E*E+D+G+G,H,F,G,G- G-I-I.J.J/K/K0L0L1K1L1L2M2M3N3N4M4N4N5O5O6N6N7O7O8P8P9O9O:P:P;O;P;P>Q>Q?P?P@Q@QAPAPDODOEPEPFOFOGPGOGOHNHNIOIOJNJNKMKMLNL NLMLMMLMLNKNKOLOKOKPJP 9,B,B-D-7-7.6.6/4/G/4/4030312191212313531314040535151323213130404/G/G0H0H1I1@1I1I3J3D3J3J4K4K5E5K5K6L6L7F7L7L9M9G9M9M;G; G;M;M=H=M=M?J?M?M9L9L6K6K4J4J3I3I1H1H0G0G/E/E.D. 93<393947475856566765657675759 >3@3@4=4=5:5:696<6;6;7878878:89899797:6:9:8:8;5;5<8<7<7=5=6=6>7>6>6@5@5A6A6B5B9B9C6C6D9D9E7EFEEEEF8F8GFGEGEH8H8IDI@I@J7J 7J7K@K@LAL6L6M5MBM6M6N4N4O8O8P9P4P4QGQFQFR4R5R5SDSBSBT8T8QCQCPGPFPFO:O:N9NENEQ9Q9P8P8O6O6L7L7J8J8E;E;DFDFC<C<B;BHBHA8A8@ 8@G@G?9?9>B>B=C=9=:=:<D<D;:;;;;:D:D9;9<9<8D8D7=7?7?6C6C5A5A?D?D>F>E>E= 073738/8/9.9393:.:.;3;3</</=3=3>4>0>2>2? .A2A KAMAMCJCMCMEIEMEMF .C3C.C.E4E.E.F /G6G/G/I5I0I0K4K1K1L HGLGLIGIKIKKFKJKJL GMIMIN 8V<V<W?W @VCV' },
  deals = { 24, 24, '!+6.4747/:,F,I/I4R4V7VOSR-R*O*7 #:/F/F4:4 #*:/BQBV:V=QD/D*= #35454P3P #L5M5MPLP #<?D?DG<G !>ABABE>E #?B@B@D?D' },
  journal = { 24, 24, '!*3/3/070?4G0Q0Q3V3VSGRBU=U7R*S #,6.6.M7M>Q6O,P #T6R6RMIMBQJOTP #0272>6>N8K0K #A6H2P2PKHKAN 3777<977373<7<<>7<3<3A7A<C7A3A3F7F:G !>KD?F6I1O-W*T4P6S6N<H>K>FA #E?L4T-L6 EFNEEFEINH' },
  flag = { 13, 13, ',)-)-*,*,+5+5,7,,,,-/-/.,.3.3/5/,/,0=0<0<1,1,2<2<3=3,3,4=4=5,5,6.6-6-7,7,8-8-9,9,:-:-;,;,<-<-=,=,>->-?,?,@)@1@-@-55556>6 >6=6=777:7:8:/8/=/=.>.6.6-5->->.=.=0505/3/3././*4*' },
  layers = { 14, 13, '4*7*7+9+2+2,4,0,0-2-.-..0.,.,/*////0,0?0=0=1.10102;29293234344747/:/1/3/3.8.6.6-5-50<0</A/?/?.;.;-=-9-9,;,7, -3.3.4+4+5-5-6/6/71718383999797:5:598988;8;7:7=7=6<6?6?5@5>5>4=4@4>4>3=3 ,9.9-9-:*:,:,;.;.<0<0=3=3>2>9>7>7?4?4>9>9=;=;<=<=;?;?:>:A:?:?9=9' },
  aim = { 13, 13, '5)6)6*4*4+6+6,7,3,3-1-9-9.;././/0/./.0/0.0.1-1-2.2.3,3,4.4*4*5)5.5.6)6,6,7.7.8-8-9.9.:/:/;0;.;/;/<3<3=1=9=7=7>3>5>5?6?6@ 6@5@5A6A5A5B5<;<;;<;:;;;;:<:<9=9=8<8<7>7>6<6A6A5B5<5=5=4>4>3<3<2=2=1<1<0;0;/</:/ 426263733334248485252686767737474868' },
  peak = { 24, 22, '8+9+9,:,8,:,:.;.;0<0<1 515343446444453536263637 =2=3:3:494>4>57576>6>78788?8?9@9898:@:@;A;8;8<7<A<A=B=7=7>B>B?C?6?6@C@CADA5A5BFBEBEC5C5DEDEESE6E6FFFFGTG6G6HUHUIVI6I6JVJ VJVKWK6K7K7LWLWM7M7NWNWO7O7P(PWPWQ(Q(M)M)L(L(K*K*J)J)I+I+H*H*G+G+F,F,E+E,E,D-D-C,C-C-B.B.A-A.A.@/@/?.?/?/>/@.@.B-B-D,D,F ,F+F+I*I*K)K)M(M(P7P7GHGHFTFTGFGFEGEGDGEIEIDSDRDRCJCJBRBQBQAKAK@Q@P@P?K?K>J>P>O>O=J=J<I<O<N<N;I;J;J:M:M9J9K9K8L8L7K7KEEE EEEBFBF@ 2?3?2?2@1@' },
  pine = { 22, 23, '=*>*>+?+<+<,<+>+>,@,@-=-=.<.A.A/B/;/;0<09091819190;0;1<1<0909/90;0;/?/?0B0B1C1 =2>2>3?3<3<4;4@4;4;5;4=4=5@5@6A6<6<797B79798888979<9;9;:7:79;9;8=8<8<99997?7?8C8C9D9?9@9@:D:D9C9C8B8B7:7:6 H2I2I3J3G3G5K5G5G6E6G6G5J5J6L6K6K4I4 2526361617474828383959 H7I7I8H8H9G9J9G9G:F:G:G9I9I:K:K;L;H;J;J<M<M=K= 2:2;3;1;1<0<4<0<0>1>0>0?.?0?0<2<2=5=5>3>4>4?6? =:>:>;?;<;<<;<@<;<;=:=:?9?9@8@8A7A7B8B6B6C5C:C7C7D5D5C:C:B;B;A<A:A;A;@C@CADA?A@A@BEBECFCACCCCDFDFCECEBDBDACAC@B@B?<?<>A> A>A=== H=I=I>J>G>G?K?K@I@IAHALALBMBJBKBKCNCNDODLD 2?2@3@1@1A0A4A0A0B/B0B0A2A2B4B3B3C =B>B>C?C<C<D;D@D;D;E:E:F9F9G:G9G9H8H8I7I7J8J6J6K7K5K5L4LGLBLBM3M3N3M<M<N?N?LDLDMHMHNINHNHMGMGLFLFK9K:K:JEJDJDI:I;I;HCHCG CG<G<FBFAFAE=E .C.D-D0D/D/E-E HCICIDJDJEKEIEIFHFLFLGMGGGGHFHMHMINIFIGIGJOJLJLKHKIKILIJNJNKPK 2D2E1E1F0F4F0F0G/G/H.H.I-I-J,J,K+K3K+K+L+K1K1L2L2J4J/J0J0I5I5H1H2H2G5G 1P3P3Q1Q =P>P>Q=Q=R>R>SQS*S*TQT HPIPIQHQ' },
  sea = { 24, 22, 'B)BFSF-F-GSGRGRH.H/H/IRIQIQJ/J0J0KPKOKOL1L2L2MNM @,@.?.?/@/@0>0>1@1@2=2=3@3@5;5;6@6@7:7:89899@9@:8:8;7;@;@<6<6=7=7>5>@>@?4?4@3@@@@A2A2B1B@B@C0C1C1B2B2A3A3@4@4?5?5>@>@=@> @>7>7;8;8:9:99@9@8@9:9:7;7;5<5<4 D0D1E1E2F2D2D3G3G4H4D4D5I5I6J6D6D7E7E8D8D9E9E:D:D;E;E<D<D=E=E>D>D?E?E@D@DAEAEBDBPBPCDCDBNBNAOAO@N@N?O?N?N>M>M=N=M=M<L<L; L;M;K;K:L:J:J9I9L9K9K8H8H7G7J7 )O+O+P.P 5O7O7P:P AOCOCPFP MOOOOPRP -R.R.S3S3R4R 9R:R:S?S?R@R ERFRFSKSKRLR QRRRRSWSWR' },
  hut = { 24, 22, 'H-L-L.H.H/N/4/4030O0O1212212P2P3131404Q42425/5/6R6R7S7.7.8-80809,9T9T:,:,;-;+;+<*<U<U=V=)=-=->R>.>.?-?-@.@.A-A-B.B.C-C-D -D.D.E-E-F2F.F.G-G-H.H.I-I@I.I.J-J-K.K.L-L-M@M.M.N-N-O(OWOWP(P(OBOBNHNHMBMBLHLHKBKBJHJHIBIBHFHFGHGBGHGHHHFBFBEHEHDBDBCHC HCHBBBBOQOQNRNRMJMQMQLRLRKQKQJRJRIJIQIQHRHRGQGQFRFJFQFQERERDQDQCRCRBQBQARAR@Q@Q?R?RO.O.I2I2H9H3H3G2G2H5H5G6G6F5F5E6E6D5D 5D5C6C6B9B2B2E2B9B9F@F9F9G8G9G9A2A2B5B5I.I.<S<S;U;U<-<-9R9R8S8S90906P6P5R5 *R.R 1R5R >RBR ERIR RRVR' },
  lorry = { 20, 12, ')+?+?,),)-?-?.).)/?/?0)0)1?1?2)2)3?3?4)4)5?5)5)7-7+7+8)8)9+9*9*:):)5?5?7173738?8?9C939494:C:C8D8A8A7E7E6A6N6N7J7K7K8N8N9 N9L9L:M:M5N5A5A4N4K4K3A3A2B2B1A1A0B0B/A/H/H1I1I2I1H1H/G/G.A. .8080919-9-:.:,:,;-;-<1<1=-=-<1<1;2;2:0: F8I8I9J9E9E:F:F;E;E<J<I<I=F=F<I<I;J;J:I:' },
  bus = { 20, 12, '+*I*I+J+*+*,),K,+,+-)-).+.+/)/)0+0+1)1)2N2N3)3)4N4)4)6N6.6.7)7)8-8,8,9)9):,:,63637D7C7C8485859B9B:5:56I6I7N7N8J8K8K9N9N: N:K:K6N6N5N6)6)202011110000/1/1.0.0-1-1262617170606/7/7.6.6-7-72<2<1=1=0<0</=/=.<.<-=-=2B2B1C1C0B0B/C/C.B.B-C-C2H2H1I1I0 I0H0H/I/I.H.H-I-I2M2M1N1M1M/L/L.M.L.L-K- 08181939.9.:/:/;.;.<3<2<2=/=0=0>1>1<2<2;3;3:2: F8G8G9I9D9D:E:E;D;D<I<H<H=E=F=F>G>G<H<H;I;I:H:' },
  train = { 23, 13, '1+7+6+6,2,2-6-6.2.2/6/60202101H17172/2/3.37374.4.57576.6.77778.8/8/9797:.:.;-;2;1;1<,<,=+=0=0>*>+>+=,=,<-<-;.;.:6:6;8;7; 7;719192H2H39394R4R59596R6R79798R8:8:99998>8>9B9A9A:@:@;@8G8G9R9K9K:H:I:I;J;J9P9P:R:R;Q;R;R<R3P3P2R2R1P1P0R0R/O/O.R.G.G/ G/I/H/H0G0G-R-R,T,F,F+T+T,R,R4H4H1?1?0;0;/?/?.;.;1B1B0D0D/B/ ;:=:=;>;:;:<;<9<9=:=:>;>9>:>:?>?=?=@;@;?=?=>?>?=>=><?<=< C:F:F;G;B;B<C<C=B=B>C>C?B?G?E?E@D@D?F?F>G>G=F=F<G< L;O;O<P<K<K=L=L>K>L>L?P?N?N@M@M?O?O>P>P=O= 3<5<3<3=2=2>3>3?2?6?5?5@3@3?5?5>6>6=5=' },
  plane = { 23, 12, 'R*T*T+Q+Q,P,T,T-O-O.S.S/N/N0M0S0S1.1212252531314(4Q4)4)5(5(6)6)7(7(8)8)9(9(4,4,5B5B6C6.63637D7D8E8=8?8?9E9E:F:@:B:B;G;G< G<D<D7C7C6B6B4D4D5O5L5L6E6F6F7F4)4)3(3(2)2)1(1(0)0)/(/(4+4+3,3,2-2,2,4747383827274;4;3<3<2;2;4>4>3?3?2>2>4B4B3C3C2B2B4E4 E4E3G3G2F2F4I4I3R3R2S2I2I4545010;0 39494:3:3;4;4<5<2<2=5=4=4>3>' },
  call = { 20, 12, '3+A+A,B,2,2-4-3-3.1.1/2/0/0010/0/11112.2H2H3M3+3+4)4M4)4)6N6-6-7)7)8,8,9)9)64647C7B7B85859B9B6J6J7N7N8K8K9N9N6M6M5M6)6)4 )4+4+3.3.2:2:-;-9-:-:2D2D1F1E1E0C0C/D/C/C.B.B-C-A- /8282939.9.:/:/;.;.<3<2<2=/=/<2<2;3;3:2: E8H8H9I9D9D:E:E;D;D<I<H<H=E=E<H<H;I;I:H:' },
})
-- One of the woodcut signs (the dock, the map buttons, the cards) at a point of the screen
function M.pic(g, name, x, y)
  local d = PIC:get(name)
  if not d then return end
  -- kept as the packed string: unpacked strokes of all the signs would hold a hundred kilobytes for good
  x, y = x - d[1] - 40, y - d[2] - 40
  for w in d[3]:gmatch('%S+') do
    -- ! and # precede filled black and paper polygons. Coordinate bytes start at 40.
    local style = w:byte(1)
    local t = { w:byte(style < 40 and 2 or 1, -1) }
    for q = 1, #t, 2 do
      local a, b = t[q], t[q + 1]
      t[q], t[q + 1] = a - (a > 92 and 1 or 0) + x, b - (b > 92 and 1 or 0) + y
    end
    if style < 40 then g:polygon(t, style == 33 and BLACK or WHITE) else g:polyline(t) end
  end
end

-- which woodcut a place gets: by its people, its works and its own turn of chance, the same every time
local function townName(t, i, core)
  local pop, r = Town.pop(t), roll(i, 77, 6)
  local plant = Town.count(t, 'factory') + Town.count(t, 'plant') + Town.count(t, 'mine') > 0
  if not core then return pop >= 1500 and 't' .. (r % 2 + 1) or 'v' .. (r % 3 + 1) end
  if pop < 200 then return 'v' .. (r % 3 + 1) end
  if pop < 1200 then return plant and 't3' or 't' .. (r % 2 + 1) end
  if t.id == 1 then return 'c4' end
  return plant and r > 2 and 'c3' or 'c' .. (r % 2 + 1)
end
local function markHero(x, y)
  rec[#rec+1] = {x - 14, clamp(y - 27, YA, YB - 29), 29, 30, 4}
  spent = spent + 5
end
local function drawPin(g, p)
  local x, y = p[1]+14, p[2]+12
  g:circle(x,y,12,WHITE)
  g:circle(x,y,10,BLACK)
  g:polygon({x-8,y+5, x+8,y+5, x,y+17},BLACK)
  g:circle(x,y-3,3,WHITE)
  g:polygon({x-5,y+5, x-4,y+1, x,y, x+4,y+1, x+5,y+5},WHITE)
end

local function townCut(cuts, name)
  local d = cuts[name]
  if not d then
    d = TOWNS:get(name, true)
    local n = #d[4] // 4 + 1
    for _ in d[3]:gmatch(' ') do n = n + 1 end
    d = { d, n }
    cuts[name] = d
  end
  return d
end
-- The picture of a town hex. lean 0: every hex its woodcut; 1: the outer hexes of a town a plain sign, the middles
-- still woodcuts; 2: plain signs, but the hero's town. Chosen for the whole view at once, so a tap never changes it
local function townKind(t, i, lean, pin)
  local core = t.cells[1] == i
  if lean == 0 or lean == 1 and core or i == pin then return townName(t, i, core) end
  return core and 'mc' or 'mt'
end
local function drawTown(x, y, cuts, name)
  local d = townCut(cuts, name)
  rec[#rec+1] = {x, y, d[1], 0, 5}
  spent = spent + d[2]
end

-- The part of the world round a hex, a hex 80 pixels wide
local cells
local function drawLocal(center, sel, pin, trace)
  local river, road, line = newPen(), newPen(), newPen()
  local rawRiver, rawCoast, sea = newRaw(), newRaw(), {}
  local seen, busy = {}, {}
  local net = Wd.net()
  local function to(pen) return function(a, b, c, d) seg(pen, a, b, c, d) end end
  local cx, cy = Wd.xy(center)
  local origin = clamp(cx * 80 + cy % 2 * 40, 200, Wd.w * 80 - 240)
  cy = clamp(cy, 3, Wd.h - 4)
  cells = {}
  for i = 1, Wd.w * Wd.h do
    local a, b = Wd.xy(i)
    local x, y = 240 + a * 80 + b % 2 * 40 - origin, MIDY + (b - cy) * 69
    if x >= 0 and x < 480 and y >= 107 and y <= 530 then cells[#cells + 1] = { x, y, i } end
  end
  for k = 1, #cells do
    local x, y, i = cells[k][1], cells[k][2], cells[k][3]
    local rd, rl = {}, {}
    for d = 1, 6 do
      local j, e = near(i, d), d % 6 + 1
      local key = j and ekey(i, j)
      local x1, y1, x2, y2 = x + VX[d], y + VY[d], x + VX[e], y + VY[e]
      if j and not seen[key] then
        seen[key] = true
        if Wd.river(i, j) then rawSeg(rawRiver, x1, y1, x2, y2) end
        -- the border between two countries: a heavy dash along the side of the hex
        local na, nb = Wd.nat(i), Wd.nat(j)
        if na ~= nb and na > 0 and nb > 0 then
          local ax, ay, bx, by = x1 + (x2 - x1) / 5, y1 + (y2 - y1) / 5, x2 - (x2 - x1) / 5, y2 - (y2 - y1) / 5
          border(ax, ay, bx, by, true)
        end
        if (W(i) == nil) ~= (W(j) == nil) then
          rawSeg(rawCoast, x1, y1, x2, y2)
          local wx, wy = x, y
          if W(i) == nil then wx, wy = x + VX[d] + VX[e], y + VY[d] + VY[e] end
          for q = 1, 2 do
            local px, py = q == 1 and x1 or x2, q == 1 and y1 or y2
            local kk = (px + 2048) * 8192 + py + 2048
            local s = sea[kk] or { 0, 0, px, py }; sea[kk] = s
            s[1], s[2] = s[1] + (wx - px) / 46, s[2] + (wy - py) / 46
          end
          sea[#sea + 1] = { x1, y1, x2, y2 }
        end
      end
      if j then
        local mx, my = (x1 + x2) / 2, (y1 + y2) / 2
        if net.road[key] then rd[#rd + 1] = { mx, my } end
        if net.rail[key] then rl[#rl + 1] = { mx, my } end
        if net.road[key] then busy[i] = true end
      end
    end
    local town = Wd.owner(i)
    if #rd > 0 and M.on[2] then
      for _, p in ipairs(hexPaths(rd, x, y, town)) do
        ply(road, offset(p, 2.5)); ply(road, offset(p, -2.5))
      end
    end
    if #rl > 0 and M.on[3] then
      for _, p in ipairs(hexPaths(rl, x, y, town)) do
        track(offset(p, 8))
      end
    end
  end
  drawPen(road)
  road, seen, rawRiver.id, rawCoast.id = nil, nil, nil, nil
  if rawRiver.n + rawCoast.n > 24 then S.collect() end
  rounded(rawRiver, function(a, b, c, d) seg(river, a - 1, b - 1, c - 1, d - 1); seg(river, a + 1, b + 1, c + 1, d + 1) end, 3)
  rounded(rawCoast, function(a, b, c, d) seg(line, a, b, c, d); seg(line, a, b + 1, c, d + 1) end, 2.5)
  drawPen(line); drawPen(river)
  line, river, rawRiver, rawCoast = nil, nil, nil, nil
  -- Release the road graph before building the ripples along the coast.
  if #sea > 0 then S.collect() end
  for q = 5, 15, 5 do
    if #sea == 0 then break end
    local r, water = newRaw(), newPen()
    for _, s in ipairs(sea) do
      local a, b = sea[(s[1] + 2048) * 8192 + s[2] + 2048], sea[(s[3] + 2048) * 8192 + s[4] + 2048]
      local la, lb = max(0.3, (a[1] ^ 2 + a[2] ^ 2) ^ 0.5), max(0.3, (b[1] ^ 2 + b[2] ^ 2) ^ 0.5)
      rawSeg(r, a[3] + a[1] / la * q, a[4] + a[2] / la * q, b[3] + b[1] / lb * q, b[4] + b[2] / lb * q)
    end
    rounded(r, q == 15 and function(a, b, c, d) if fl(a + b) % 3 > 0 then seg(water, a, b, c, d) end end or to(water), 1)
    drawPen(water)
  end
  sea = nil
  S.collect()

  -- towns, the chosen hex and the road just travelled
  local cuts = {}

  -- Towns come before the land, which takes what is left. The woodcuts give way to plain signs only when the towns
  -- alone would not fit, and for the whole view at once: the chosen hex does not change how a town is drawn
  local lean = 0
  while lean < 2 do
    local need = 0
    for k = 1, #cells do
      local x, i = cells[k][1], cells[k][3]
      local id = Wd.owner(i)
      if id and x >= 26 and x <= 453 then need = need + townCut(cuts, townKind(S.st.towns[id], i, lean, pin))[2] end
    end
    if spent + need <= budget - 40 then break end
    lean = lean + 1
  end
  local hx, hy, hs
  for k = 1, #cells do
    local x, y, i = cells[k][1], cells[k][2], cells[k][3]
    local id = Wd.owner(i)
    if id and x >= 26 and x <= 453 then drawTown(x, y, cuts, townKind(S.st.towns[id], i, lean, pin)) end
    if i == pin then hx, hy, hs = x, y, id end
    if trace then
      for d = 1, 3 do
        local j = near(i, d)
        if j and trace[ekey(i, j)] then
          local ux, uy = VX[d] + VX[d % 6 + 1], VY[d] + VY[d % 6 + 1]
          for h = 0, 3 do
            local px, py = round(x + ux * h / 4), round(y + uy * h / 4)
            if px > 3 and px < 476 and py > YA + 3 and py < YB - 3 then ink(px - 2, py - 2, 5, 5) end
          end
        end
      end
    end
  end
  cuts = nil
  treePts = {}
  -- The land comes last and stops at the budget: roads, towns and the hero are never lost. The hexes are taken
  -- in a scattered order, so a shortage never leaves the lower half of the map empty
  local n = #cells
  local jump = 1
  for _, q in ipairs({ 17, 19, 23 }) do if n % q ~= 0 then jump = q; break end end
  -- A dense forest creates many short-lived tables on Lua builds with a slow collector.
  local mark = S.memKB()
  for m = 1, n do
    if spent >= budget then break end
    if m % 4 == 0 and S.memKB() > mark + 96 then S.collect(); mark = S.memKB() end
    local c = cells[(m * jump) % n + 1]
    local x, y, i = c[1], c[2], c[3]
    if x >= 34 and x <= 445 and not Wd.owner(i) and (M.on[4] or W(i) ~= nil) then
      drawNature(i, x, y, busy[i])
    end
  end
  treePts = nil
  if hx and hx > 16 and hx < 463 then markHero(hx, hy - (hs and 16 or 0)) end
  -- names of the towns: a plate under the picture
  for k = 1, #cells do
    local x, y, i = cells[k][1], cells[k][2], cells[k][3]
    local id = Wd.owner(i)
    if M.on[1] and id and S.st.towns[id].cells[1] == i and y >= 118 and y <= 524 then
      local name = Town.name(S.st.towns[id])
      local w = min(150, S.U.width(name, 17) + 14)
      local by = y + 18; local bx = clamp(x - w // 2, 6, (by > 298 and 416 or 474) - w) -- not under the side buttons
      V.cut(bx - 1, by - 1, w + 2, 26); V.box(bx, by, w, 24); V.box(bx + 1, by + 1, w - 2, 22)
      label(bx + 7, by + 2, name, 17)
    end
  end
  V.cut(10, 544, 78, 24); V.box(10, 544, 78, 24)
  label(22, 546, Wd.KM .. S.L(' км', ' km'), 16)
end

-- The whole world on one screen
-- A cell on the overview is a pure function of its index. Do not retain a table per hex.
local function overviewPos(i, sx, sy)
  local a,b = Wd.xy(i)
  return 10.001 + (a + 0.25 + b % 2 * 0.5) * sx, 110.001 + (b + 0.5) * sy
end
local function drawOverview(sel, pin, trace)
  local sx, sy = 460 / Wd.w, 452 / Wd.h
  local road, rails = newPen(), newPen()
  local rc, rr = newRaw(), newRaw()
  local net = Wd.net()
  local ex, ey = {}, {}
  for d = 1, 6 do ex[d], ey[d] = VX[d] * sx / 80, VY[d] * sy / 69 end
  local function center(i)
    local x,y = overviewPos(i,sx,sy)
    return round(x),round(y)
  end
  for i = 1, Wd.w * Wd.h do
    local x, y = overviewPos(i,sx,sy)
    for d = 1, 3 do
      local j, e = near(i, d), d + 1
      if j then
        local key = ekey(i, j)
        local shore = (W(i) == nil) ~= (W(j) == nil)
        if shore or Wd.river(i, j) then
          local x1, y1, x2, y2 = x + ex[d], y + ey[d], x + ex[e], y + ey[e]
          rawSeg(shore and rc or rr, x1, y1, x2, y2)
        end
        local na, nb = Wd.nat(i), Wd.nat(j)
        if na ~= nb and na > 0 and nb > 0 then
          local x1, y1, x2, y2 = x + ex[d], y + ey[d], x + ex[e], y + ey[e]
          local ax, ay, bx, by = x1 + (x2 - x1) / 4, y1 + (y2 - y1) / 4, x2 - (x2 - x1) / 4, y2 - (y2 - y1) / 4
          border(ax, ay, bx, by, false)
        end
        local qx, qy = x + ex[d] + ex[e], y + ey[d] + ey[e]
        if M.on[2] and net.road[key] then
          seg(road, x, y, qx, qy)
          seg(road, x, y, x, y + 1); seg(road, x, y + 1, qx, qy + 1)
        end
        if M.on[3] and net.rail[key] then
          seg(rails, x + 2, y + 3, qx + 2, qy + 3)
          local mx, my = (x + qx) / 2 + 2, (y + qy) / 2 + 3
          seg(rails, mx, my, mx - (qy - y) * 0.2, my + (qx - x) * 0.2)
        end
      end
    end
    if W(i) == 1 then stroke({round(x - sx / 3), round(y), round(x + sx / 3), round(y)}) end
  end
  drawPen(road); drawPen(rails)
  road, rails, rc.id, rr.id = nil, nil, nil, nil
  S.collect()
  -- Smooth at full resolution in bounded batches. The raw neighbours span batch boundaries.
  local function waterways(raw, double)
    local pen = newPen()
    rounded(raw, function(a, b, c, d)
      seg(pen, a, b, c, d)
      if double then seg(pen, a, b + 1, c, d + 1) end
      if #pen.pos >= 240 then
        drawPen(pen); pen = newPen()
        S.collect()
      end
    end, 1, 3)
    drawPen(pen)
  end
  waterways(rc, true)
  rc = nil
  S.collect()
  waterways(rr, false)
  rr = nil
  S.collect()
  for id, t in ipairs(S.st.towns) do
    local x,y = center(t.cells[1])
    local pop = Town.pop(t)
    local big = pop >= 1200
    ink(x - (big and 3 or 2), y - (big and 3 or 2), big and 7 or 5, big and 7 or 5)
    if id == 1 then spent = spent + 1; V.box(x - 6, y - 6, 13, 13) end
  end
  for i = 1, Wd.w * Wd.h do
    local x,y = center(i)
    if trace then for d = 1, 3 do local j = near(i, d); if j and trace[ekey(i, j)] then ink(x - 1, y - 1, 4, 4) end end end
    if i == sel then spent = spent + 1; V.box(x - 8, y - 8, 17, 17) end
  end
  -- waves along whole rows of sea, then mountains and forests
  for b = 1, Wd.h - 1, 2 do
    local pts = {}
    for a = 0, Wd.w do
      local i = a < Wd.w and Wd.idx(a, b)
      if i and W(i) == 0 then
        local x, y = overviewPos(i,sx,sy)
        local n = #pts
        pts[n + 1], pts[n + 2], pts[n + 3], pts[n + 4] = round(x - sx * 0.25), round(y + 1), round(x + sx * 0.25), round(y - 1)
      else stroke(pts); pts = {} end
    end
  end
  local all = Wd.w * Wd.h
  for n = 1, all do
    if spent >= budget then break end
    local i = (n * 37) % all + 1
    if M.on[4] and W(i) == nil and not Wd.owner(i) then
      local x, y = center(i)
      if T(i) == 3 then stroke({ x - 5, y + 4, x - 1, y - 4, x + 5, y + 4, x + 2, y - 1, x + 1, y + 3, x, y - 2 })
      elseif B(i) == 1 then
        if i % 2 == 0 then stroke({ x - 3, y + 3, x - 3, y - 3, x - 5, y + 1, x - 1, y + 1, x - 3, y - 3, x - 3, y + 3, x + 3, y + 5, x + 3, y - 1, x + 1, y + 3, x + 5, y + 3, x + 3, y - 1 }) end
      elseif T(i) == 2 then if i % 2 == 0 then stroke({ x - 5, y + 2, x - 2, y - 2, x + 2, y - 2, x + 5, y + 2 }) end end
    end
  end
  if pin then local x,y = center(pin); markHero(x,y) end
  -- the capital and the cities are named
  for id, t in ipairs(S.st.towns) do
    if M.on[1] and (Town.pop(t) >= 1200 or t.cells[1] == sel or t.cells[1] == pin) then
      local x,y = center(t.cells[1])
      local name = Town.name(t)
      local w = S.U.width(name, 14) + 6
      local bx, by = clamp(x - w // 2, 2, 478 - w), min(y + 8, YB - 16)
      V.cut(bx, by, w, 17); label(bx + 3, by, name, 14)
    end
  end
end

-- The strokes of the map onto a canvas: the reader's, or the picture's (66_raster). With `over`, the names and the
-- hero's mark are kept aside for the reader to draw on top of the picture
local DETAIL = 2400
local function replay(g, list, over, from, upto)
  local f = S.U.font
  for k = from or 1, upto or #list do
    local p = list[k]
    if type(p) == 'number' then drawGrass(g, p); goto next end
    if type(p) == 'string' then
      traceLine(g, (S.Iso.unpack(p)))
      goto next
    end
    do
      local r = p[5]
      if over and (r == 4 or r == 2) then over[#over + 1] = p
      elseif r == 5 then townPic(g, p[3], p[1], p[2])
      elseif r == 4 then drawPin(g, p)
      elseif not r then traceLine(g, p)
      elseif r == 0 then g:rect(p[1], p[2], p[3], p[4], WHITE)
      elseif r == 1 then g:rect(p[1], p[2], p[3], p[4], BLACK)
      elseif r == 3 then g:rect(p[1], p[2], p[3], p[4])
      else g:text(p[1], p[2], p[3], { font = f(p[4]) }) end
    end
    ::next::
  end
end
-- The picture is worked out when something it shows has changed; M.draw only repeats the strokes
local keyNow
-- M.quick: the map moves every half second (the film of a journey), so it is drawn as lines, not made a picture
M.quick = false
M.on = { true, true, true, true } -- names of towns, roads, railways, hills and forest
-- One optional number per save. Only the four layer bits are used.
local function view()
  local bits = 0
  for k = 1, 4 do if not M.on[k] then bits = bits | (1 << (k-1)) end end
  return bits
end
local function saveView()
  local bits = view()
  S.st.mapView = bits ~= 0 and bits or nil
end
function M.toggle(k)
  M.on[k] = not M.on[k]
  saveView()
end
S.on('load', function(st)
  local bits = (st.mapView or 0) & 15 -- ignore the retired 0.35.0/1 style bit
  st.mapView = bits ~= 0 and bits or nil
  for k = 1, 4 do M.on[k] = bits & (1 << (k-1)) == 0 end
end)
S.on('begin', saveView)
-- The picture is made in four steps, each in its own call of the reader (U.heavy.map, between two frames): the land
-- as strokes, the strokes onto the canvas in two halves, the canvas packed and decoded. Together they take up to 2.5 million Lua
-- steps, which one call of on_draw cannot hold: 0.36.0 closed on the reader ("App timed out", on_draw).
local function keyOf()
  local st = S.st
  M.center = M.center or st.towns[st.hero.town].cells[1]
  M.pin = M.pin or st.towns[st.hero.town].cells[1]
  local raster = S.Raster.able() and not M.quick
  -- the chosen hex is drawn on top (selRing), so a tap on the local map never makes the picture again
  return table.concat({ raster and 'r' or budget, view(), M.big and 1 or 0, M.center, M.big and M.sel or 0, M.pin, M.traceId or 0, st.day // 28, S.ru and 1 or 0, st.seed }, ':'), raster
end
local stage -- nil, or the half-made picture: { key, canvas, names on top, all strokes on the canvas }
local function alive() local b = ctx and ctx.budget; if b and b.extend then pcall(b.extend, b, 20000) end end
-- step 1: the land as strokes (as a picture it takes all the land there is, DETAIL; as lines it keeps to budget)
local function strokes(key, raster)
  if M.rec then M.forget(); S.collect() end -- discard the previous picture before panning
  rec, spent, seed = {}, 0, S.st.seed
  alive()
  local lines = budget
  if raster then budget = DETAIL end
  local ok, err = pcall(function()
    if M.big then drawOverview(M.sel, M.pin, M.trace) else drawLocal(M.center, M.sel, M.pin, M.trace) end
  end)
  budget = lines
  if not ok then error(err, 0) end
  M.rec, M.cells = rec, cells
  rec, cells = {}, nil
  S.collect() -- drop construction tables before expanding strokes for the display
  if raster then stage = { key } else keyNow = key end
end
-- steps 2 and 3: everything but the names and the hero's mark onto the canvas, half the strokes at a call; the names
-- and the mark stay on top as the reader's own text
local function canvas()
  alive()
  local n = #M.rec
  if not stage[2] then
    stage[2], stage[3] = S.Raster.new(YB - YA + 1, YA), {}
    replay(stage[2], M.rec, stage[3], 1, n // 2)
  else
    replay(stage[2], M.rec, stage[3], n // 2 + 1, n)
    M.rec, stage[4] = stage[3], true
  end
  S.collect()
end
-- step 4: the canvas packed and decoded
local function picture()
  alive()
  local bmp = S.Raster.bmp(stage[2])
  local key = stage[1]
  stage = nil
  S.collect()
  M.img = S.Raster.decode(bmp)
  bmp = nil
  if M.img then keyNow = key; return end
  M.forget() -- this reader shows no pictures: the map is lines from now on
end
-- the next step to take, or nil when the map is ready to show
function M.next()
  local st = S.st
  if not (st and st.hero) then return end
  local key, raster = keyOf()
  if key == keyNow then return end
  if stage and stage[1] == key then return stage[4] and picture or canvas end
  stage = nil
  return function() strokes(key, raster) end
end
-- all steps at once: the film of a journey (lines) and the tests
function M.ready()
  for _ = 1, 5 do local f = M.next(); if not f then return end; f() end
end
function M.forget()
  treePts, stage = nil, nil
  keyNow, M.rec, M.cells, M.img, rec, cells = nil, nil, nil, nil, nil, nil
end
-- Only the chosen hex has a visible outline: three rings over the map
local function selRing(g)
  if M.big or not M.sel then return end
  for _, c in ipairs(M.cells or {}) do
    if c[3] == M.sel then
      local x, y = c[1], c[2]
      for qq = 94, 84, -5 do -- whole numbers: a fractional step gave two rings here and three on the reader
        local q, pts = qq / 100, {}
        for d = 1, 7 do local e = (d - 1) % 6 + 1; pts[#pts + 1] = clamp(round(x + VX[e] * q), 0, 479); pts[#pts + 1] = round(y + VY[e] * q) end
        stroke(pts, g)
      end
      return
    end
  end
end
local function paint(g)
  M.ready()
  if M.img then g:image(M.img, 0, YA) end
  replay(g, M.rec)
  selRing(g)
end
-- The reader refused a line: its frame is full. What is drawn stays on the screen, the rest of the land is left out,
-- and the next picture is made lighter. Never rebuild or redraw at once: that work in the middle of a frame is what
-- the reader's watchdog closes the app for. A lack of memory gets one retry after the picture is dropped.
local retrying = false
M.limits = 0
-- the map's budget, read or set by the tests
function M.budget(n) if n then budget = n; keyNow = nil end return budget end
function M.draw(g)
  local ok, err = pcall(paint, g)
  if ok then retrying = false; return end
  if err == 'limit_exceeded' then
    M.limits = M.limits + 1
    local was = budget
    budget = max(200, budget * 3 // 4)
    if S.Log and S.Log.note then S.Log.note('map: the reader refused a line; budget ' .. was .. ' -> ' .. budget) end
    -- one new frame with the lighter picture, so the buttons over the map come back; none once it is as light as it gets
    if budget < was then S.U.redraw() end
    return
  end
  local submitted = M.rec ~= nil
  M.forget()
  S.collect()
  local oom = type(err) == 'string' and (err:find('not enough memory', 1, true) or err:find('out of memory', 1, true))
  if retrying or not oom then retrying = false; error(err, 0) end
  if submitted then retrying = true; S.U.redraw() else paint(g) end
end
-- the hex under a point of the screen
function M.hexAt(x, y)
  local best, bd
  if M.big and keyNow then
    local sx,sy = 460 / Wd.w, 452 / Wd.h
    for i = 1, Wd.w * Wd.h do
      local px,py = overviewPos(i,sx,sy)
      local d = (round(px) - x) ^ 2 + (round(py) - y) ^ 2
      if not bd or d < bd then best, bd = i,d end
    end
    if bd and bd <= 20 * 20 then return best end
    return
  end
  for _, c in ipairs(M.cells or {}) do
    local d = (c[1] - x) ^ 2 + (c[2] - y) ^ 2
    if not bd or d < bd then best, bd = c[3], d end
  end
  if best and bd <= 48 * 48 then return best end
end
-- move the view by hexes; the middle stays inside the world
-- a swipe drags the land under the finger, as on the reader's own pages
function M.swipe(u, v)
  if M.big then return end
  if math.abs(u) >= math.abs(v) and math.abs(u) < 40 then u = u < 0 and -80 or 80 end
  M.move(-round(u / 80), -round(v / 69))
end
function M.move(dx, dy)
  local x, y = Wd.xy(M.center)
  M.center = Wd.idx(clamp(x + dx, 2, Wd.w - 3), clamp(y + dy, 3, Wd.h - 4))
end
