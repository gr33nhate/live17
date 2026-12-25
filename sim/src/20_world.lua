-- The world: a map of hexes, towns that stand on them and roads between the towns.
local S = Sim
local L, hash = S.L, S.hash
local W = { w = 30, h = 20, KM = 5, TOWNS = 24 }   -- a hex is 5 km across
-- three sizes of a world: hexes across, hexes down, towns. The size is kept with the world
local SIZES = { { 20, 13, 12 }, { 26, 17, 18 }, { 30, 20, 24 } }   -- a larger one does not fit the reader's memory
function W.size(n)
  n = SIZES[n] and n or 3
  W.w, W.h, W.TOWNS, W.n = SIZES[n][1], SIZES[n][2], SIZES[n][3], n
  return n
end
function W.sizeOf(n) return SIZES[n] end
S.W = W
local NAMES = { {'Арфельд','Arfeld'}, {'Кленовая','Klenova'}, {'Мшары','Mshary'}, {'Вороний Брод','Crowford'}, {'Залесье','Zalesye'},
  {'Тихая Гавань','Quiet Haven'}, {'Каменка','Kamenka'}, {'Лисий Нос','Foxnose'}, {'Белая Гора','Whitehill'}, {'Сосновка','Sosnovka'},
  {'Ольховец','Olkhovets'}, {'Медный Ключ','Copperwell'}, {'Ветряки','Windmills'}, {'Старые Дворы','Oldyards'}, {'Ракитное','Rakitnoe'},
  {'Гремячий','Gremyachy'}, {'Дальний Кут','Farcorner'}, {'Яснополье','Yasnopole'}, {'Камыши','Reeds'}, {'Горелый Мост','Burntbridge'},
  {'Чистые Воды','Clearwater'}, {'Полынь','Polyn'}, {'Журавли','Cranes'}, {'Красный Яр','Redbank'} }
W.NAMES = NAMES

function W.idx(x, y) return y * W.w + x + 1 end
function W.xy(i) i = i - 1; return i % W.w, i // W.w end
-- The six sides of a hex, clockwise from the east: E, SE, SW, W, NW, NE (odd rows stand half a hex to the right)
local EVEN = { {1,0}, {0,1}, {-1,1}, {-1,0}, {-1,-1}, {0,-1} }
local ODD = { {1,0}, {1,1}, {0,1}, {-1,0}, {0,-1}, {1,-1} }
function W.side(i, d)
  local x, y = W.xy(i)
  local o = (y % 2 == 0 and EVEN or ODD)[d]
  local nx, ny = x + o[1], y + o[2]
  if nx >= 0 and nx < W.w and ny >= 0 and ny < W.h then return ny * W.w + nx + 1 end
end
function W.near(i)
  local out = {}
  for d = 1, 6 do local j = W.side(i, d); if j then out[#out + 1] = j end end
  return out
end
function W.dist(a, b)
  local ax, ay = W.xy(a); local bx, by = W.xy(b)
  local aq, bq = ax - (ay - ay % 2) // 2, bx - (by - by % 2) // 2
  local dq, dr = aq - bq, ay - by
  return (math.abs(dq) + math.abs(dr) + math.abs(dq + dr)) // 2
end
-- The land as it is drawn: s sea, l lake, p meadow, a fields, f forest, h hills, H wooded hills, m mountains.
-- For the rules of the towns it is one of four: p plain, f forest, h hills, w water
local BASE = { s = 'w', l = 'w', p = 'p', a = 'p', f = 'f', h = 'h', H = 'h', m = 'h' }
function W.raw(i) return S.st.land:sub(i, i) end
function W.land(i) return BASE[S.st.land:sub(i, i)] end
function W.free(i) local c = S.st.land:sub(i, i); return c ~= 's' and c ~= 'l' and c ~= 'm' end   -- a town can stand here
function W.ekey(i, j) if i > j then i, j = j, i end return i * 1024 + j end
-- rivers run along the sides of the hexes
function W.river(i, j)
  local r = W.riv
  if not r then r = {}; for _, k in ipairs(S.st.riv or {}) do r[k] = true end; W.riv = r end
  return r[W.ekey(i, j)]
end
-- which roads and rails cross which side: counted from the roads, never saved
function W.net()
  local n = W.nets
  if not n then
    n = { road = {}, rail = {} }
    for _, r in ipairs(S.st.roads) do
      local p = r[5]
      for k = 1, #p - 1 do
        local key = W.ekey(p[k], p[k + 1])
        n.road[key] = true
        if r[4] == 1 then n.rail[key] = true end
      end
    end
    W.nets = n
  end
  return n
end

-- which town stands on a hex: counted from the towns, never saved
function W.owner(i)
  local o = W.own
  if not o then
    o = {}
    for id, t in ipairs(S.st.towns) do for _, c in ipairs(t.cells) do o[c] = id end end
    W.own = o
  end
  return o[i]
end
-- how many hexes of a kind of land lie around a town; a river by the town is water too
function W.around(t, kind)
  local n, seen = 0, {}
  for _, c in ipairs(t.cells) do
    for d = 1, 6 do
      local i = W.side(c, d)
      if i then
        if not seen[i] and W.land(i) == kind and not W.owner(i) then seen[i] = true; n = n + 1 end
        if kind == 'w' and W.river(c, i) then n = n + 1 end
      end
    end
  end
  return n
end

-- Smooth heights: random values on a coarse lattice, blended in between
local function field(seed, salt, x, y, n)
  local gx, gy = x // n, y // n
  local fx, fy = x % n, y % n
  local function v(a, b) return hash(seed, salt, a, b) % 256 end
  local top = v(gx, gy) * (n - fx) + v(gx + 1, gy) * fx
  local bot = v(gx, gy + 1) * (n - fx) + v(gx + 1, gy + 1) * fx
  return (top * (n - fy) + bot * fy) // (n * n)
end
-- The land: heights with the sea on one or two sides of the map, woods, lakes and the mainland where towns may stand
local function makeLand(st)
  local seed, n = st.seed, W.w * W.h
  local hgt, out = {}, {}
  local sides, edge = {}, {}
  for k = 1, 4 do sides[k] = hash(seed, 31, k) % 3 == 0 and 1 or 0 end
  sides[hash(seed, 32) % 4 + 1] = 2
  for i = 1, n do
    local x, y = W.xy(i)
    local v = (field(seed, 1, x, y, 4) * 2 + field(seed, 5, x, y, 2)) // 3 + 14
    edge[1], edge[2], edge[3], edge[4] = x, W.w - 1 - x, y, W.h - 1 - y
    for k = 1, 4 do if edge[k] < 3 then v = v - sides[k] * (3 - edge[k]) * 26 end end
    hgt[i] = v
  end
  -- the sea is the low land joined to the edge of the map; other hollows are lakes
  local sea, queue = {}, {}
  for i = 1, n do
    local x, y = W.xy(i)
    if hgt[i] < 92 and (x == 0 or y == 0 or x == W.w - 1 or y == W.h - 1) then sea[i] = true; queue[#queue + 1] = i end
  end
  local at = 1
  while queue[at] do
    for d = 1, 6 do local j = W.side(queue[at], d); if j and not sea[j] and hgt[j] < 92 then sea[j] = true; queue[#queue + 1] = j end end
    at = at + 1
  end
  for i = 1, n do
    local x, y = W.xy(i)
    local v, wood = hgt[i], field(seed, 2, x, y, 3)
    out[i] = sea[i] and 's' or v < 80 and 'l' or v > 196 and 'm' or v > 168 and (wood > 130 and 'H' or 'h') or wood > 136 and 'f' or 'p'
  end
  -- the mainland: the largest piece of land
  local part, best, size = {}, 0, 0
  for i = 1, n do
    if not part[i] and out[i] ~= 's' and out[i] ~= 'l' then
      local q, k = { i }, 1
      part[i] = i
      while q[k] do
        for d = 1, 6 do local j = W.side(q[k], d); if j and not part[j] and out[j] ~= 's' and out[j] ~= 'l' then part[j] = i; q[#q + 1] = j end end
        k = k + 1
      end
      if #q > size then best, size = i, #q end
    end
  end
  st.land = table.concat(out)
  return hgt, part, best
end

-- Rivers run from the heights to the water along the sides of the hexes. A corner of a hex is a point of a lattice:
-- the middle of hex (x, y) is (2x + y % 2, 3y) and its corners lie one or two steps away
local function hexAt(cx, cy)
  if cy % 3 ~= 0 then return end
  local y = cy // 3
  local xx = cx - y % 2
  if y < 0 or y >= W.h or xx % 2 ~= 0 then return end
  local x = xx // 2
  if x < 0 or x >= W.w then return end
  return y * W.w + x + 1
end
-- The three hexes and three neighbours of a river vertex. Reuse buffers while tracing a river.
local function corner(X, Y, hx, nb)
  local d = Y % 3 == 1 and 1 or -1
  hx[1], hx[2], hx[3] = hexAt(X, Y + 2*d) or 0, hexAt(X - 1, Y - d) or 0, hexAt(X + 1, Y - d) or 0
  if nb then nb[1], nb[2], nb[3], nb[4], nb[5], nb[6] = X, Y - 2*d, X - 1, Y + d, X + 1, Y + d end
end
local function makeRivers(st, hgt)
  local seed, land = st.seed, st.land
  local function wet(i) local c = land:sub(i, i); return c == 's' or c == 'l' end
  local heads = {}
  for i = 1, W.w * W.h do
    local c = land:sub(i, i)
    if c == 'm' or c == 'h' or c == 'H' then heads[#heads + 1] = { i, hash(seed, 41, i) % 1000 - (c == 'm' and 400 or 0) } end
  end
  table.sort(heads, function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end return a[1] < b[1] end)
  local riv, set, wetCorner = {}, {}, {}
  local hx, nb, h2 = {}, {}, {}
  local made = 0
  for _, hd in ipairs(heads) do
    if made >= 6 then break end
    local x, y = W.xy(hd[1])
    local X, Y = 2 * x + y % 2, 3 * y - 2
    local seen, edges, ok = {}, {}, false
    for _ = 1, 70 do
      local key = (X + 8) * 256 + Y + 8
      seen[key] = true
      corner(X, Y, hx, nb)
      if wetCorner[key] and #edges > 0 then ok = true; break end
      local done = false
      for k = 1, 3 do if hx[k] > 0 and wet(hx[k]) then done = true end end
      if done then ok = #edges > 0; break end
      local bx, by, bv, bk
      for k = 1, 5, 2 do
        local nx, ny = nb[k], nb[k + 1]
        if not seen[(nx + 8) * 256 + ny + 8] then
          corner(nx, ny, h2)
          local sum, cnt, a, b = 0, 0, nil, nil
          for q = 1, 3 do
            local i = h2[q]
            sum = sum + (i > 0 and hgt[i] or 300); cnt = cnt + 1
            if i > 0 and (i == hx[1] or i == hx[2] or i == hx[3]) then if a then b = i else a = i end end
          end
          if a and b then
            local v = sum * 4 // cnt + hash(seed, 43, nx, ny) % 40
            if not bv or v < bv then bx, by, bv, bk = nx, ny, v, W.ekey(a, b) end
          end
        end
      end
      if not bx then break end
      edges[#edges + 1] = bk; edges[#edges + 1] = key
      X, Y = bx, by
    end
    if ok and #edges >= 8 then
      made = made + 1
      for k = 1, #edges, 2 do
        if not set[edges[k]] then set[edges[k]] = true; riv[#riv + 1] = edges[k] end
        wetCorner[edges[k + 1]] = true
      end
      wetCorner[(X + 8) * 256 + Y + 8] = true
    end
  end
  st.riv = riv
  W.riv = nil
end

-- Towns: the capital near the middle of the mainland, the rest spread out so that no two stand side by side
local RANKS = { 4, 3, 3, 3, 2, 2, 2, 2, 2, 2, 2, 2 }   -- 4 capital, 3 city, 2 town, the rest are villages
local function sites(st, part, main)
  local list, sx, sy = {}, 0, 0
  for i = 1, W.w * W.h do
    if part[i] == main and W.free(i) then
      local x, y = W.xy(i)
      local edge = (x == 0 or y == 0 or x == W.w - 1 or y == W.h - 1) and 1000000000 or 0
      list[#list + 1] = { i, hash(st.seed, 7, i) % 1000000 + edge }
      sx, sy = sx + x, sy + y
    end
  end
  table.sort(list, function(a, b) if a[2] ~= b[2] then return a[2] < b[2] end return a[1] < b[1] end)
  local mid = W.idx(sx // #list, sy // #list)
  local best, bd = list[1][1], 9999
  for _, e in ipairs(list) do
    local d = W.dist(e[1], mid) * 4 + e[2] % 4
    if d < bd and e[2] < 1000000000 then best, bd = e[1], d end
  end
  local got = { best }
  for gap = 6, 2, -1 do
    for _, e in ipairs(list) do
      if #got >= W.TOWNS then break end
      local ok = e[2] < 1000000000 or gap == 2
      for _, g in ipairs(got) do if W.dist(g, e[1]) < gap then ok = false; break end end
      if ok then got[#got + 1] = e[1] end
    end
  end
  return got
end

-- How dear it is to go from a hex over the land to every other one (or just as far as `to`): round the water,
-- through the passes. With `laid`, a road follows the roads that lie there already and keeps near the straight line
local STEP = { p = 3, a = 3, f = 4, h = 6, H = 7, m = 15 }
local function spread(st, from, to, laid)
  local land = st.land
  local cost, prev, buckets, top = { [from] = 0 }, to and {} or nil, { [0] = { from } }, 0
  local stray
  if to then
    local function at(i) local x, y = W.xy(i); return x + y % 2 * 0.5, y * 0.866 end
    local ax, ay = at(from); local bx, by = at(to)
    local len = ((bx - ax) ^ 2 + (by - ay) ^ 2) ^ 0.5
    stray = function(i) local x, y = at(i); local d = math.abs((bx - ax) * (ay - y) - (ax - x) * (by - ay)) / len; return d > 3 and 3 or math.floor(d) end
  end
  local c = 0
  while c <= top do
    local b = buckets[c]
    if b then
      buckets[c] = nil
      for n = 1, #b do
        local i = b[n]
        if cost[i] == c then
          if i == to then top = -1; break end
          for d = 1, 6 do
            local j = W.side(i, d)
            local w = j and STEP[land:sub(j, j)]
            if w then
              if laid then
                if laid[W.ekey(i, j)] then w = 1 else w = w + stray(j) + hash(st.seed, 51, i + j) % 2 + (W.river(i, j) and 3 or 0) end
              end
              local v = c + w
              if not cost[j] or v < cost[j] then
                cost[j] = v; if prev then prev[j] = i end
                local q = buckets[v]; if not q then q = {}; buckets[v] = q end
                q[#q + 1] = j
                if v > top then top = v end
              end
            end
          end
        end
      end
    end
    if top < 0 then break end
    c = c + 1
  end
  return cost, prev
end
-- Roads join every town to its two nearest neighbours, then whatever is still cut off. Near means near by land:
-- two towns on the two shores of a bay are not neighbours. far[a][b] is the way by land from town a to town b
local function makeRoads(st, far)
  local T, roads, has = st.towns, {}, {}
  local function link(a, b)
    if a > b then a, b = b, a end
    local key = a * 100 + b
    if has[key] then return end
    has[key] = true
    roads[#roads + 1] = { a, b, far[a][b], 0, {} }
  end
  for a = 1, #T do
    -- Only two neighbours are used. Keep the old distance and town-ID tie break.
    local first, second
    for b = 1, #T do
      if b ~= a then
        if not first or far[a][b] < far[a][first] then second, first = first, b
        elseif not second or far[a][b] < far[a][second] then second = b end
      end
    end
    link(a, first); link(a, second)
  end
  local group = {}
  local function root(a) while group[a] ~= a do a = group[a] end return a end
  for a = 1, #T do group[a] = a end
  for _, r in ipairs(roads) do group[root(r[1])] = root(r[2]) end
  while true do
    local ba, bb, bd
    for a = 1, #T do
      for b = a + 1, #T do
        if root(a) ~= root(b) then
          local d = far[a][b]
          if not bd or d < bd then ba, bb, bd = a, b, d end
        end
      end
    end
    if not ba then break end
    link(ba, bb); group[root(ba)] = root(bb)
  end
  -- short roads are laid first: the long ones then follow them where they can
  table.sort(roads, function(p, q) if p[3] ~= q[3] then return p[3] < q[3] end if p[1] ~= q[1] then return p[1] < q[1] end return p[2] < q[2] end)
  st.roads = roads
end
-- The way of one road over the land
local function layRoad(st, r, laid)
  local from, to = st.towns[r[1]].cells[1], st.towns[r[2]].cells[1]
  local _, prev = spread(st, from, to, laid)
  local path, at = {}, to
  while at do table.insert(path, 1, at); at = prev[at] end
  if path[1] ~= from then path = { from, to } end
  for k = 1, #path - 1 do laid[W.ekey(path[k], path[k + 1])] = true end
  r[5] = path
  r[3] = (#path - 1) * W.KM
end
-- rails: from every city the shortest way by road to the capital
local function makeRails(st)
  W.graph = nil
  for id = 2, #st.towns do
    if st.towns[id].rank >= 3 then
      local path = W.route(id, 1, 'foot')
      if path then for k = 1, #path.legs do path.legs[k][4] = 1 end end
    end
  end
  W.graph, W.nets = nil, nil
end

-- Ways of going from town to town. mins and cost for the distance; what must stand at both ends
W.MODES = {
  { id = 'foot', name = {'пешком','on foot'}, per = 15, add = 0, fare = 0, tire = 4 },
  { id = 'cart', name = {'на попутной подводе','by a passing cart'}, per = 6, add = 20, fare = 2, tire = 1 },
  { id = 'bus', name = {'автобусом','by bus'}, per = 2, add = 20, fare = 3, tire = 1, tag = 'bus', from = 1928 },
  { id = 'train', name = {'поездом','by train'}, per = 1, add = 30, fare = 4, tire = 1, tag = 'train', rail = true },
}
-- nil when the way cannot be used on this road now; otherwise minutes, fare and how tiring it is
function W.leg(road, mode)
  local T = S.st.towns
  if mode.from and S.year() < mode.from then return end
  if mode.rail and road[4] ~= 1 then return end
  if mode.tag and not (S.Town.has(T[road[1]], mode.tag) and S.Town.has(T[road[2]], mode.tag)) then return end
  local km = road[3]
  local free = mode.rail and S.Trade and S.Trade.pass(road[1],road[2])
  return km * mode.per + mode.add, free and 0 or km * mode.fare, km * mode.tire // 10
end
function W.roadsOf(id)
  local g = W.graph
  if not g then
    g = {}
    for _, r in ipairs(S.st.roads) do
      g[r[1]] = g[r[1]] or {}; g[r[2]] = g[r[2]] or {}
      table.insert(g[r[1]], r); table.insert(g[r[2]], r)
    end
    W.graph = g
  end
  return g[id] or {}
end
-- The quickest way from one town to another: by one named way of going, or by the best on every road
function W.route(from, to, only)
  local T = S.st.towns
  local best, prev, done = { [from] = 0 }, {}, {}
  while true do
    local at
    for id, d in pairs(best) do if not done[id] and (not at or d < best[at] or d==best[at] and id<at) then at = id end end
    if not at or at == to then break end
    done[at] = true
    for _, r in ipairs(W.roadsOf(at)) do
      local nb = r[1] == at and r[2] or r[1]
      local m
      for _, mode in ipairs(W.MODES) do
        if not only or mode.id == only then
          local mins = W.leg(r, mode)
          if mins and (not m or mins < m) then m = mins end
        end
      end
      if m and (not best[nb] or best[at] + m < best[nb]) then best[nb] = best[at] + m; prev[nb] = { at, r } end
    end
  end
  if not best[to] then return end
  local legs, at = {}, to
  while at ~= from do table.insert(legs, 1, prev[at][2]); at = prev[at][1] end
  return { mins = best[to], legs = legs, first = #legs > 0 and (legs[1][1] == from and legs[1][2] or legs[1][1]) or to }
end
-- How long it takes to reach every other town from this one; counted once a day
local reachOf, reachDay, reach
function W.reach(from)
  if reachOf == from and reachDay == S.st.day and reach then return reach end
  local best, done = { [from] = 0 }, {}
  while true do
    local at
    for id, d in pairs(best) do if not done[id] and (not at or d < best[at] or d==best[at] and id<at) then at = id end end
    if not at then break end
    done[at] = true
    for _, r in ipairs(W.roadsOf(at)) do
      local nb = r[1] == at and r[2] or r[1]
      local m
      for _, mode in ipairs(W.MODES) do
        local mins = W.leg(r, mode)
        if mins and (not m or mins < m) then m = mins end
      end
      if m and (not best[nb] or best[at] + m < best[nb]) then best[nb] = best[at] + m end
    end
  end
  reachOf, reachDay, reach = from, S.st.day, best
  return best
end
-- The nearest other town where something can be done and the minutes to it; nil when there is none in the world
function W.nearest(from, tag)
  local dist = W.reach(from)
  local bid
  for id, t in ipairs(S.st.towns) do
    if id ~= from and dist[id] and S.Town.has(t, tag) and (not bid or dist[id] < dist[bid]) then bid = id end
  end
  if bid then return bid, { mins = dist[bid] } end
end

-- A new world. Making it is long work for the reader, so it goes in steps: W.make() returns a function that
-- does one step at a call and answers how many are left
-- Countries: every town belongs to one, and so does the land nearest to it. The first town of a country is its
-- capital; the capitals are the towns that lie farthest from one another
W.NATIONS = { {'Северная Марка','North March'}, {'Залесье','Zalesye'}, {'Приморье','Primorye'}, {'Верхние Земли','Upper Lands'}, {'Старая Гряда','Old Ridge'}, {'Южный Берег','South Shore'} }
local function makeNations(st, far, n)
  local caps = { 1 }
  while #caps < n do
    local best, most
    for id, t in ipairs(st.towns) do
      local near = 1000000
      for _, c in ipairs(caps) do if far[c][id] < near then near = far[c][id] end end
      if t.rank >= 2 and near < 100000 and near > (most or 0) then best, most = id, near end
    end
    if not best then break end
    caps[#caps + 1] = best
  end
  for id, t in ipairs(st.towns) do
    local nat, near = 1, 1000000
    for k, c in ipairs(caps) do if far[c][id] < near then nat, near = k, far[c][id] end end
    t.nat = nat
  end
  for k, c in ipairs(caps) do st.towns[c].cap = true; st.towns[c].nat = k end
  -- the land: to the country of the nearest town
  local out = {}
  for i = 1, #st.land do
    local c = st.land:sub(i, i)
    local nat = 0
    if c ~= 's' then
      local near = 1000
      for _, t in ipairs(st.towns) do local d = W.dist(i, t.cells[1]); if d < near then near, nat = d, t.nat end end
    end
    out[i] = tostring(nat)
  end
  st.nat, st.nn = table.concat(out), #caps
end
-- the country of a hex (0 at sea) and of a town; a world made before there were countries is all one
function W.nat(i) local m = S.st.nat; return m and (m:byte(i) - 48) or 1 end
function W.natOf(t) return t.nat or 1 end
function W.natName(k) return S.T(W.NATIONS[(k + S.st.seed) % #W.NATIONS + 1]) end
function W.make(seed, year, nations)
  local st = { v = S.FORMAT, sz = W.n or 3, seed = seed, y0 = year, day = 0, min = 0, rng = seed % 2147483646 + 1, news = {}, book = {},
    world = 0, worldBig = 0, outside = 1000000, towns = {}, born = 0, gone = 0, riv = {}, roads = {} }
  S.st, W.own, W.graph, W.riv, W.nets, reach = st, nil, nil, nil, nil, nil
  local stage, id, laid, road, far = 0, 0, {}, 0, {}
  return function()
    if stage == 0 then
      local hgt, part, main = makeLand(st)
      makeRivers(st, hgt)
      hgt = nil
      S.collect()
      local at = sites(st, part, main)
      local land = {}
      for i = 1, #st.land do land[i] = st.land:sub(i, i) end
      for n, cell in ipairs(at) do
        st.towns[n] = { id = n, n = (hash(seed, 3) + n - 1) % #NAMES + 1, rank = RANKS[n] or 1, cells = { cell },
          plots = {}, folk = 0, biz = 0, gov = 0, emp = 0, turn = 0 }
        for k = 1, 36 do st.towns[n].plots[k] = 0 end
        -- ploughed land lies round every place
        for d = 1, 6 do local j = W.side(cell, d); if j and land[j] == 'p' and hash(seed, 9, j) % 3 > 0 then land[j] = 'a' end end
      end
      st.land = table.concat(land)
      stage = 1
    elseif stage == 1 then
      -- how far every town is from every other by land: four towns a step
      for _ = 1, 4 do
        id = id + 1
        local t = st.towns[id]
        if not t then id = 0; makeNations(st, far, S.clamp(nations or 3, 1, 6)); makeRoads(st, far); far = nil; stage = 2; break end
        local cost = spread(st, t.cells[1])
        far[id] = {}
        for n, q in ipairs(st.towns) do far[id][n] = cost[q.cells[1]] or 100000 end
      end
    elseif stage == 2 then
      for _ = 1, 8 do
        road = road + 1
        if st.roads[road] then layRoad(st, st.roads[road], laid) else makeRails(st); laid = nil; stage = 3; break end
      end
    else
      id = id + 1
      if id > #st.towns then return 0 end
      S.Town.found(st.towns[id])
      if id == #st.towns then
        for _, t in ipairs(st.towns) do S.Town.week(t, true) end -- stations and bus stops know of each other now
        st.book = {}
        return 0
      end
    end
    return stage < 3 and #st.towns + 2 or #st.towns - id
  end
end
