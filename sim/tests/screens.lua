-- One package on every reader with a touch screen (sim/src/02_fit.lua, docs/arch/99-screens.md): the page fits the
-- screen, a finger finds the button it sees, the map has no holes, black shapes have no stripes, and on the common
-- screen of 480 by 800 nothing stands between the game and the reader.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/screens.lua
local pkg = (os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua'
local function whole(v) return math.type(v) == 'integer' end
for _, size in ipairs({ '480x800', '552x768', '758x1024', '688x1144' }) do
  local SW, SH = size:match('(%d+)x(%d+)'); SW, SH = math.tointeger(tonumber(SW)), math.tointeger(tonumber(SH))
  local PAGE = math.max(math.min(SW, SH * 3 // 5), math.min(SW, 480))
  local TALL = math.min(SH, PAGE * 5 // 3)
  local LEFT, TOP = (SW - PAGE) // 2, (SH - TALL) // 2
  local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 9, screen = size, pixels = true, files = { ['simlang.txt'] = os.getenv('LANGX') or 'ru' } })
  ctx = fake
  dofile(pkg); on_load(fake)
  local S = Sim; local U, Fit = S.U, S.Fit
  assert((Fit.on(canvas) == canvas) == (size == '480x800'), size .. ': the common screen must be drawn on directly')
  local function idle() for _ = 1, 600 do if fake.turn() <= 0 then break end end end
  local function draw()
    on_draw(fake, canvas)
    for _ = 1, 30 do if not U.busy then break end idle(); on_draw(fake, canvas) end
    assert(not S.err, S.err)
    assert(canvas.issued() <= 1024, 'commands: ' .. canvas.issued())
    for _, o in ipairs(canvas.ops()) do
      for k = 2, #o do if type(o[k]) == 'number' then assert(whole(o[k]), size .. ' ' .. o[1] .. ': not a whole number ' .. o[k]) end end
      if o[1] == 'T' then assert(o[2] >= LEFT and o[3] >= 0 and o[3] < SH, size .. ': text off the page: ' .. o[6]) end
    end
  end
  idle(); draw()
  S.Create.reroll(); S.begin(1910, 2, S.Create.p, nil, '777', 3); idle(); S.st.scenes = {}
  -- the finger on the middle of what is seen presses the button that is there; so do its corners
  local pressed = 0
  for _, name in ipairs({ 'hero', 'map', 'place', 'work', 'menu', 'press' }) do
    U.home(name); idle(); draw()
    for _, h in ipairs(U.hits) do
      for _, c in ipairs({ { h[3] // 2, h[4] // 2 }, { 1, 1 }, { h[3] - 2, h[4] - 2 } }) do
        local x, y = h[1] + c[1], h[2] + c[2]
        local a, b = Fit.touch(LEFT + x * PAGE // 480, TOP + y * TALL // 800)
        assert(math.abs(a - x) <= 1 and math.abs(b - y) <= 1, size .. ' ' .. name .. ': the finger is off')
        pressed = pressed + 1
      end
    end
  end
  -- a real tap: the last tab of the dock opens the journal
  U.home('hero'); draw()
  on_input(fake, { type = 'pointer', phase = 'down', x = LEFT + 432 * PAGE // 480, y = TOP + 750 * TALL // 800 })
  on_input(fake, { type = 'pointer', phase = 'up', x = LEFT + 432 * PAGE // 480, y = TOP + 750 * TALL // 800 })
  assert(U.stack[1][1] == 'journal', size .. ': the tap opened ' .. U.stack[1][1])
  -- the map and the town cover their place: every point of it comes from a layer, none is left empty
  for _, name in ipairs({ 'map', 'world', 'place' }) do
    S.Map.big = name == 'world'
    U.home(name == 'place' and 'place' or 'map'); idle(); draw()
    local rows, holes, area = {}, 0, 0
    for _, o in ipairs(canvas.ops()) do if o[1] == 'I' then
      local img = o[6]
      for y = 0, o[5] - 1 do for x = 0, o[4] - 1 do
        local X, Y = o[2] + x, o[3] + y
        rows[Y] = rows[Y] or {}
        if img.bits[o[8] + y][o[7] + x] == nil then holes = holes + 1 end
        if not rows[Y][X] then rows[Y][X] = true; area = area + 1 end
      end end
    end end
    local from, tall = 82, 494
    if name ~= 'place' then
      local want = PAGE * ((from + tall) * TALL // 800 - from * TALL // 800)
      assert(area == want, size .. ' ' .. name .. ': covered ' .. area .. ' of ' .. want)
    else assert(area > PAGE * 390 * TALL // 800, size .. ': the town is small: ' .. area) end
    -- rounding may leave the last row of a picture empty: white on white
    assert(holes <= (name ~= 'map' and size ~= '480x800' and PAGE or 0), size .. ' ' .. name .. ': empty points ' .. holes)
    S.Map.big = false
  end
  -- a black triangle of rows: each row of the screen between its first and last one holds ink
  local seen = {}
  local pen = { polyline = function(_, p) for k = 1, #p - 3, 2 do if p[k + 1] == p[k + 3] then seen[p[k + 1]] = true end end assert(#p <= 256) end }
  local tri = {}
  for k = 0, 30 do local a, b = 100, 130 + k; if k % 2 == 1 then a, b = b, a end; for _, v in ipairs({ a, 200 + k, b, 200 + k }) do tri[#tri + 1] = v end end
  Fit.on(pen):polyline(tri)
  for y = TOP + 200 * TALL // 800, TOP + 231 * TALL // 800 - 1 do assert(seen[y], size .. ': a white stripe at ' .. y) end
  print(size .. ' OK: page ' .. PAGE .. 'x' .. TALL .. ', touches ' .. pressed)
  Sim, ctx = nil, nil
end
print('screens OK')
