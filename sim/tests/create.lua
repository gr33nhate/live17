-- The hero screen with the reader's font, which is wider than the emulator's: the line under each stat must stay
-- left of its '-' button and clear of every frame, in both languages, with the font up to 30% wider.
--   SIM_PKG=sim/pkg lua5.4 sim/tests/create.lua
for _, SCALE in ipairs({ 1, 1.15, 1.3 }) do
  local fake, g = dofile('sim/tests/fake.lua')({ seed = 9, timers = true })
  local size = fake.fonts.size
  fake.fonts.size = function(self, n)
    local f = size(self, n); local m = f.measure
    f.measure = function(s, t) return math.ceil(m(s, t) * SCALE) end
    return f
  end
  ctx = fake
  dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
  on_load(fake)
  local S = Sim
  for _, ru in ipairs({ 'ru', 'en', 'zh', 'es', 'pl','vi' }) do
    S.setLang(ru); S.Create.reroll(); S.U.home('creator'); on_draw(fake, g)
    local boxes = {}
    for _, op in ipairs(g:ops()) do if op[1] == 'R' and op[6] == 0 and op[4] > 14 then boxes[#boxes + 1] = op end end
    for _, op in ipairs(g:ops()) do
      if op[1] == 'T' and op[3] > 240 and op[3] < 640 then
        local x2 = op[2] + S.U.width(op[6], op[4])
        assert(not (op[2] < 200 and x2 > 222), ('%s: "%s" runs into the button (font x%s)'):format(ru, op[6], SCALE))
        for _, b in ipairs(boxes) do
          local cross = op[2] < b[2] + b[4] and x2 > b[2] and op[3] + 2 < b[3] + b[5] and op[3] + op[4] > b[3]
          assert(not cross or op[2] > b[2] and x2 < b[2] + b[4], ('"%s" crosses a frame (font x%s)'):format(op[6], SCALE))
        end
      end
    end
  end
end
print('hero screen: stat lines clear of the buttons with a font up to 30% wider OK')
