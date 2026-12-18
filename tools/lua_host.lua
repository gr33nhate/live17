-- tools/lua_host.lua: Interactive XTOS Licorice 2.0 Host Bridge for Web Simulator & Screenshot Renderer
_G.__TEST = true
-- In the browser version (web/) the page sets L17WEB: it keeps the saves and calls L17handle itself
local WEB = rawget(_G, 'L17WEB')
local sdDir = WEB and '/sd' or arg and arg[1] or ".sim_sd"
-- The stock firmware gives the app none of these, so the game must not see them here either
local io, os, collectgarbage, print = io, os, collectgarbage, print

local WIDTHS = dofile('tools/font_widths.lua')

local function utf8len(s)
  s = tostring(s or '')
  local _, c = s:gsub('[^\128-\191]', '')
  return c
end

local function jsonEsc(s)
  s = tostring(s or '')
  return (s:gsub('[\\"%c]', function(c)
    if c == '\\' then return '\\\\'
    elseif c == '"' then return '\\"'
    elseif c == '\n' then return '\\n'
    elseif c == '\r' then return '\\r'
    elseif c == '\t' then return '\\t'
    else return string.format('\\u%04x', string.byte(c)) end
  end))
end

-- The reader carries out about 1024 commands per redraw and silently drops the rest; so does this canvas
local HOST_LIMIT = 1024
local function makeCanvas(opsList)
  local count = 0
  local function room() count = count + 1; return count <= HOST_LIMIT end
  return {
    ops = opsList,
    issued = function() return count end,
    fresh = function() count = 0 end, -- a frame drawn over the last one: the limit is per redraw
    clear = function(self, c)
      for i = #self.ops, 1, -1 do self.ops[i] = nil end
      count = 0
      self.ops[1] = string.format('["C",%d]', c or 0)
    end,
    rect = function(self, x, y, w, h, st)
      if not room() then return end
      local fill = (st and st.fill) and 1 or 0
      local col = (st and st.color == 0) and 0 or 1
      self.ops[#self.ops + 1] = string.format('["R",%d,%d,%d,%d,%d,%d]', math.floor(x+0.5), math.floor(y+0.5), math.floor(w+0.5), math.floor(h+0.5), fill, col)
    end,
    polyline = function(self, pts)
      if not room() then return end
      assert(#pts <= 122, 'polyline longer than about 60 points')
      local out = {}
      for k = 1, #pts do out[k] = string.format('%d', math.floor(pts[k] + 0.5)) end
      self.ops[#self.ops + 1] = '["P",' .. table.concat(out, ',') .. ']'
    end,
    line = function(self, x1, y1, x2, y2)
      if not room() then return end
      self.ops[#self.ops + 1] = string.format('["L",%d,%d,%d,%d]', math.floor(x1+0.5), math.floor(y1+0.5), math.floor(x2+0.5), math.floor(y2+0.5))
    end,
    text = function(self, x, y, s, f)
      if not room() then return end
      local sz = 20
      local bold = 0
      if type(f) == 'table' and f.font then
        sz = f.font.n or 20
        bold = f.font.bold and 1 or 0
      end
      self.ops[#self.ops + 1] = string.format('["T",%d,%d,%d,%d,"%s"]', math.floor(x+0.5), math.floor(y+0.5), sz, bold, jsonEsc(s))
    end,
    image = function(self, layerObj, ox, oy)
      if not room() then return end
      if layerObj and layerObj.ops then
        self.layerCost = layerObj.canv.issued()
        -- Splice cached layer ops directly (skipping layer's initial clear so background stays white)
        for i = 2, #layerObj.ops do
          self.ops[#self.ops + 1] = layerObj.ops[i]
        end
      end
    end
  }
end

local mainOps = {}
local screenCanvas = makeCanvas(mainOps)

local function makeFont(sz, isBold)
  local fobj = {
    n = sz, bold = isBold,
    measure = function(_, s)
      local tab, sum = WIDTHS[isBold and 2 or 1], 0
      for _, c in utf8.codes(tostring(s or '')) do sum = sum + (tab[c] or 600) end
      return math.ceil(sum * sz / 1000)
    end
  }
  return fobj
end

-- The sandbox of the debug emulator: what a test writes stays in memory, the saves on the card are not touched
local sand
_G.ctx = {
  storage = {
    read = function(_, k)
      if sand and sand[k] ~= nil then return sand[k] or nil end
      local f = io.open(sdDir .. '/' .. k, 'rb')
      if not f then return nil end
      local d = f:read('*a'); f:close()
      return d
    end,
    write = function(_, k, v)
      if sand then sand[k] = tostring(v or ''); return true end
      local f = io.open(sdDir .. '/' .. k, 'wb')
      if not f then return false end
      f:write(tostring(v or '')); f:close()
      if WEB then WEB.saved(k, (tostring(v or ''):gsub('[%%\128-\255]', function(c) return string.format('%%%02X', c:byte()) end))) end
      return true
    end,
    remove = function(_, k) if sand then sand[k] = false; return true end; os.remove(sdDir .. '/' .. k); if WEB then WEB.removed(k) end; return true end,
    exists = function(_, k) if sand and sand[k] ~= nil then return sand[k] ~= false end; local f = io.open(sdDir .. '/' .. k, 'rb'); if f then f:close() end; return f ~= nil end,
  },
  clock = { millis = function() return math.floor(os.clock() * 1000) + 1000 * (os.time() % 100000) end },
  after = function() return false end,
  set_tick = function() return false end,
  fonts = {
    size = function(_, n) return makeFont(n, false) end,
    bold = function(_, n) return makeFont(n, true) end,
    small = makeFont(20, false),
  },
  layers = {
    create = function(_, w, h)
      local lops = {'["C",0]'}
      local lcanv = makeCanvas(lops)
      return {
        ops = lops, canv = lcanv,
        draw = function(_, fn) lcanv.fresh(); fn(lcanv) end -- the limit is per call; what was drawn before stays
      }
    end
  },
  device = { battery = function() return { percent = 94 } end },
  gc = {
    count = function() return collectgarbage('count') end,
    collect = function() collectgarbage('collect') end,
  },
  invalidate = function() end,
  package = (function() -- the data section: the texts of the game (tools/text_bank.py)
    local open = io.open
    local function file(n) local f = open('Life17/data/' .. n, 'rb'); if not f then return nil end; local d = f:read('a'); f:close(); return d end
    return { read = function(_, n) return file(n) end, exists = function(_, n) return file(n) ~= nil end }
  end)(),
  quit = function() _G.L17left = true end, -- the page shows that the app has been closed
}

package.path = './Life17/?.lua' -- the parts of the game, as in the package
local function loadBundle()
  local f = assert(loadfile('Life17/index.lua'))
  _G.io, _G.os, _G.collectgarbage, _G.print = nil, nil, nil, nil
  f()
  on_load(ctx)
  App.V.hostFilm = true -- no timers here: the page turns the pictures of a journey with the command FILM
end

loadBundle()
local Debug = not WEB and dofile('tools/debug_cheats.lua') or nil
local message, spent, longest = '', 0, 0

-- How much the reader would have to work: VM instructions in all and the longest stretch without a break
local resume = coroutine.resume
local function measured(fn)
  if WEB then return fn() end
  spent, longest = 0, 0
  local n
  local function tick() spent = spent + 1; n = n + 1; if n > longest then longest = n end end
  coroutine.resume = function(co, ...)
    n = 0; debug.sethook(co, tick, '', 1000)
    return resume(co, ...)
  end
  n = 0; debug.sethook(tick, '', 1000)
  local ok, e = pcall(fn)
  debug.sethook(); coroutine.resume = resume
  if not ok then message = 'Ошибка: ' .. tostring(e) end
end

local function dumpStateJson()
  -- Step any pending cooperative coroutine to completion immediately on desktop!
  local guard = 0
  while App and App.V and App.V.task and guard < 500 do
    App.V.step(true)
    guard = guard + 1
  end
  screenCanvas.layerCost = 0; screenCanvas.fresh()
  local work, stretch = spent, longest
  measured(function() on_draw(ctx, screenCanvas) end)
  local paint = spent; spent, longest = work, stretch
  local V = App.V
  local p = V.person
  collectgarbage('collect')
  local gc = collectgarbage('count')
  return string.format(
    '{"screen":"%s","gc":%.1f,"cash":%d,"energy":%d,"edu":%d,"year":%d,"draws":%d,"work":%d,"stretch":%d,"paint":%d,"left":%s,"film":%s,"sand":%s,"msg":"%s","ops":[%s]}',
    jsonEsc(V.screen or ''), gc, p and p.cash or 0, p and p.energy or 0, p and p.edu or 1, V.year or 0, screenCanvas.issued() + (screenCanvas.layerCost or 0),
    work, stretch, paint, tostring(_G.L17left == true), tostring(V.Way ~= nil and V.Way.film ~= nil and V.screen == 'way' or V.mapMore == true), tostring(sand ~= nil), jsonEsc(message),
    table.concat(mainOps, ',')
  )
end

-- One line from the page is one command; the answer is the screen as JSON (nil means quit)
local OLD = { quickgame = true }
local handle1
local function handle(line)
  message = ''; _G.L17left = nil
  if line == 'LIST' then -- what the page can start: { name: [[key, title], ...] }
    local out = {}
    for name, list in pairs(Debug.info()) do
      local t = {}; for k, e in ipairs(list) do t[k] = string.format('["%s","%s"]', jsonEsc(e[1]), jsonEsc(e[2])) end
      out[#out + 1] = string.format('"%s":[%s]', name, table.concat(t, ','))
    end
    return '{' .. table.concat(out, ',') .. '}'
  end
  local answer
  measured(function()
    if Debug then Debug.before() end
    answer = handle1(line)
    local guard = 0
    while answer and App.V.task and guard < 5000 do App.V.step(true); guard = guard + 1 end
  end)
  if answer == true then return dumpStateJson() end
  return answer
end
handle1 = function(line)
  local cmd, a1, a2, a3, a4 = line:match('^(%S+)%s*(%S*)%s*(%S*)%s*(%S*)%s*(%S*)')
  if cmd == 'CLICK' then
    local x, y = tonumber(a1) or 0, tonumber(a2) or 0
    on_input(ctx, { type = 'pointer', phase = 'down', x = x, y = y })
    on_input(ctx, { type = 'pointer', phase = 'up', x = x, y = y, down_x = x, down_y = y })
  elseif cmd == 'DRAG' then
    local x1, y1, x2, y2 = tonumber(a1) or 0, tonumber(a2) or 0, tonumber(a3) or 0, tonumber(a4) or 0
    on_input(ctx, { type = 'pointer', phase = 'down', x = x1, y = y1 })
    on_input(ctx, { type = 'pointer', phase = 'up', x = x2, y = y2, down_x = x1, down_y = y1 })
  elseif cmd == 'BACK' or cmd == 'KEY' then
    -- The reader repeats "down" for one press, so the emulator does too
    local k = cmd == 'BACK' and 'back' or a1
    on_input(ctx, { type = 'key', key = k, phase = 'down' })
    on_input(ctx, { type = 'key', key = k, phase = 'down' })
    on_input(ctx, { type = 'key', key = k, phase = 'up' })
  elseif cmd == 'FILM' then
    local V = App.V
    if V.Way and V.Way.film then V.run(function() return V.ready(V.act(V.Way.tick)) end, false)
    elseif V.mapMore then V.mapGo = true end -- the second frame of the map, over the first
  elseif cmd == 'RELOAD' then
    loadBundle()
  elseif cmd == 'CHEAT' then
    local V = App.V; local p = V.person
    if Debug and not OLD[a1] then
      -- tests never spoil the saves of the player
      if not sand and a1 ~= 'lang' and a1 ~= 'god' and a1 ~= 'events' then sand = {} end
      message = Debug.run(a1, a2, a3) or ''
    elseif a1 == 'cash' and p then p.cash = p.cash + 250; V.dirty = true
    elseif a1 == 'energy' and p then p.energy = 100; p.satiety = 100; p.stress = 0; p.illness = 0
    elseif a1 == 'edu' and p then p.edu = 4; p.stats = {7,7,7,9,9,7}
    elseif a1 == 'fame' and V.Politics and V.World.S(V.hero) then V.Politics.addFame(V.World.S(V.hero), 35)
    elseif a1 == 'skill' and p then
      local cid = (V.Jobs and V.Jobs.current and V.Jobs.current.craftId) or 1
      V.Hero.gainCraft(p, cid, 25)
      if V.Jobs and V.Jobs.current then
        V.Jobs.current.weeklyPay = V.Jobs.effectivePay(p, V.Jobs.current.basePay, cid)
      end
    elseif a1 == 'quickgame' then
      V.candidate, V.draft, V.pending, V.nn, V.nd, V.start = nil, '74219', 1, 2, 5, 1932
      V.originPick = tonumber(a2) or 1
      V.Hero.reroll(); App.mods.ui_shell.createLife()
    elseif a1 == 'goto' and a2 ~= '' then
      V.screen = a2; V.layerKey = nil; if V.World then V.World.prepare() end
    end
  elseif cmd == 'SAND' then -- on: writes stay in memory; off: forget them and start again from the card
    sand = a1 == 'on' and {} or nil; loadBundle()
  elseif cmd == 'EVAL' then
    local code = line:match('^EVAL%s+(.+)$') or ''
    local fn = load(code)
    if fn then local ok, e = pcall(fn); if not ok then message = tostring(e) end else message = 'syntax error' end
  elseif cmd == 'LEAVE' then
    if on_leave then on_leave(ctx) end
    return ''
  elseif cmd == 'QUIT' then
    return nil
  elseif cmd ~= 'DRAW' then
    return ''
  end
  return true
end

if WEB then
  _G.L17handle = handle
  return
end

for line in io.lines() do
  local out = handle(line)
  if not out then break end
  if out ~= '' then io.write(out, '\n'); io.flush() end
end
