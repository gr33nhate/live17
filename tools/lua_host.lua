-- tools/lua_host.lua: Interactive XTOS Licorice 2.0 Host Bridge for Web Simulator & Screenshot Renderer
_G.__TEST = true
local sdDir = arg[1] or ".sim_sd"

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

local function makeCanvas(opsList)
  return {
    ops = opsList,
    clear = function(self, c)
      for i = #self.ops, 1, -1 do self.ops[i] = nil end
      self.ops[1] = string.format('["C",%d]', c or 0)
    end,
    rect = function(self, x, y, w, h, st)
      local fill = (st and st.fill) and 1 or 0
      local col = (st and st.color == 0) and 0 or 1
      self.ops[#self.ops + 1] = string.format('["R",%d,%d,%d,%d,%d,%d]', math.floor(x+0.5), math.floor(y+0.5), math.floor(w+0.5), math.floor(h+0.5), fill, col)
    end,
    line = function(self, x1, y1, x2, y2)
      self.ops[#self.ops + 1] = string.format('["L",%d,%d,%d,%d]', math.floor(x1+0.5), math.floor(y1+0.5), math.floor(x2+0.5), math.floor(y2+0.5))
    end,
    text = function(self, x, y, s, f)
      local sz = 20
      local bold = 0
      if type(f) == 'table' and f.font then
        sz = f.font.n or 20
        bold = f.font.bold and 1 or 0
      end
      self.ops[#self.ops + 1] = string.format('["T",%d,%d,%d,%d,"%s"]', math.floor(x+0.5), math.floor(y+0.5), sz, bold, jsonEsc(s))
    end,
    image = function(self, layerObj, ox, oy)
      if layerObj and layerObj.ops then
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
      local str = tostring(s or '')
      local chars = utf8len(str)
      local spaces = select(2, str:gsub(' ', ''))
      local factor = isBold and 0.56 or 0.52
      return math.floor(((chars - spaces) * factor + spaces * 0.28) * sz + 0.5)
    end
  }
  return fobj
end

_G.ctx = {
  storage = {
    read = function(_, k)
      local f = io.open(sdDir .. '/' .. k, 'rb')
      if not f then return nil end
      local d = f:read('*a'); f:close()
      return d
    end,
    write = function(_, k, v)
      local f = io.open(sdDir .. '/' .. k, 'wb')
      if not f then return false end
      f:write(tostring(v or '')); f:close()
      return true
    end
  },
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
        ops = lops,
        draw = function(_, fn) fn(lcanv) end
      }
    end
  },
  device = { battery = function() return { percent = 94 } end },
  gc = {
    count = function() return collectgarbage('count') end,
    collect = function() collectgarbage('collect') end,
  },
  invalidate = function() end,
}

local function loadBundle()
  dofile('Life17/index.lua')
  on_load(ctx)
end

loadBundle()

local function dumpStateJson()
  -- Step any pending cooperative coroutine to completion immediately on desktop!
  local guard = 0
  while App and App.V and App.V.task and guard < 500 do
    App.V.step(true)
    guard = guard + 1
  end
  on_draw(ctx, screenCanvas)
  local V = App.V
  local p = V.person
  collectgarbage('collect')
  local gc = collectgarbage('count')
  return string.format(
    '{"screen":"%s","gc":%.1f,"cash":%d,"energy":%d,"edu":%d,"year":%d,"ops":[%s]}',
    jsonEsc(V.screen or ''), gc, p and p.cash or 0, p and p.energy or 0, p and p.edu or 1, V.year or 0,
    table.concat(mainOps, ',')
  )
end

for line in io.lines() do
  local cmd, a1, a2, a3, a4 = line:match('^(%S+)%s*(%S*)%s*(%S*)%s*(%S*)%s*(%S*)')
  if cmd == 'DRAW' then
    io.write(dumpStateJson(), '\n'); io.flush()
  elseif cmd == 'CLICK' then
    local x, y = tonumber(a1) or 0, tonumber(a2) or 0
    on_input(ctx, { type = 'pointer', phase = 'down', x = x, y = y })
    on_input(ctx, { type = 'pointer', phase = 'up', x = x, y = y, down_x = x, down_y = y })
    io.write(dumpStateJson(), '\n'); io.flush()
  elseif cmd == 'DRAG' then
    local x1, y1, x2, y2 = tonumber(a1) or 0, tonumber(a2) or 0, tonumber(a3) or 0, tonumber(a4) or 0
    on_input(ctx, { type = 'pointer', phase = 'down', x = x1, y = y1 })
    on_input(ctx, { type = 'pointer', phase = 'up', x = x2, y = y2, down_x = x1, down_y = y1 })
    io.write(dumpStateJson(), '\n'); io.flush()
  elseif cmd == 'BACK' then
    on_input(ctx, { type = 'key', key = 'back', phase = 'up' })
    io.write(dumpStateJson(), '\n'); io.flush()
  elseif cmd == 'RELOAD' then
    loadBundle()
    io.write(dumpStateJson(), '\n'); io.flush()
  elseif cmd == 'CHEAT' then
    local V = App.V; local p = V.person
    if a1 == 'cash' and p then p.cash = p.cash + 250; V.dirty = true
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
      if not V.World.Cities() or #V.World.Cities() == 0 then
        V.seed = 74219; V.sizeId = 1; V.year = 1952; V.base = 1952; V.day = 12; V.date(6)
        V.World.gen()
        V.person = V.Hero.spawn(V.Hero.reroll())
        V.screen = 'map'; V.World.prepare()
      end
    elseif a1 == 'goto' and a2 ~= '' then
      V.screen = a2; V.layerKey = nil; if V.World then V.World.prepare() end
    end
    io.write(dumpStateJson(), '\n'); io.flush()
  elseif cmd == 'EVAL' then
    local code = line:match('^EVAL%s+(.+)$') or ''
    local fn = load(code)
    if fn then pcall(fn) end
    io.write(dumpStateJson(), '\n'); io.flush()
  elseif cmd == 'QUIT' then
    break
  end
end
