-- The package itself, driven by random taps on both languages: nothing may fail, nothing may leave the screen, and
-- no call may work longer than the reader allows.   lua5.4 sim/tests/ui.lua [taps] [seed]
-- ONLY=ru_line (ru_whole, en_line, en_whole, zh_line, zh_whole): one of the six walks, so that they can go at the same time
local TYPED = {} -- every name the walk typed (see the Russian check)
local TAPS, SEED = tonumber(arg and arg[1]) or 3000, tonumber(arg and arg[2]) or 1
local hook = debug.sethook
local heap, limit = dofile('sim/tests/heap.lua')
_G.__cg, collectgarbage = collectgarbage, nil -- the reader has no collectgarbage, only ctx.gc: the game must do without it
local fails = 0
local function check(ok, text) if not ok then fails = fails + 1; if fails < 3000 then print('FAIL ' .. text) end end end
for _, lang in ipairs{ 'ru', 'en', 'zh', 'es', 'pl','vi' } do
  for _, bank in ipairs{ 'line', 'whole' } do if (os.getenv('ONLY') or lang .. '_' .. bank) == lang .. '_' .. bank then
    local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, scratch = true, seed = SEED * 7 + #lang })
    if bank == 'whole' then fake.package.open_text = nil end
    fake.files['simlang.txt'] = lang
    _G.ctx = nil
    dofile('sim/tests/strict.lua')
    dofile((os.getenv('SIM_PKG') or 'sim/pkg') .. '/index.lua')
    local S -- the reader's loader reads the game's code in on_load
    -- how long one call works, in VM instructions
    local steps, longest, where = 0, 0, ''
    local function timed(name, fn, ...)
      steps = 0
      fake.extended = 0
      local function count() steps = steps + 1000 end
      local make = coroutine.create
      coroutine.create = function(f) local co = make(f); hook(co, count, '', 1000); return co end -- a hook is for one coroutine
      hook(count, '', 1000)
      local ok, err = pcall(fn, ...)
      hook()
      coroutine.create = make
      -- 11 seconds from extend(): the reader let 8 million pass, half of it is kept free. Not in on_draw: 0.36.0 closed there with 2.5 million
      local limit = fake.extended > 0 and not name:find('draw', 1, true) and 4000000 or 1500000
      check(steps <= limit, name .. ' worked for ' .. steps .. ' instructions, the reader allows ' .. limit)
      if steps > longest then longest, where = steps, name .. (Sim and Sim.U.stack[#Sim.U.stack] and ' at ' .. Sim.U.stack[#Sim.U.stack][1] or '') end
      check(ok, name .. ': ' .. tostring(err))
    end
    timed('on_load', on_load, fake)
    S = Sim
    local seen, draws, most = {}, 0, 0
    -- every cent moves from one account to another (S.pay): between two looks at the same life the sum stays
    local lastSt, lastLo, lastHi
    local function cash()
      local st = S.st
      local top = S.U.stack[#S.U.stack]
      if not (st and st.towns and st.world) or (top and top[1] == 'gen') then lastSt = nil; return end -- the world is still being made
      local h = st.hero
      local sum = st.world + (h and (h.cash or 0) + (h.bank or 0) or 0)
      for _, t in ipairs(st.towns) do sum = sum + t.folk + t.biz + t.gov + (t.state or 0) end
      local lo, hi = sum % 1000000000, (st.worldBig or 0) + sum // 1000000000
      if lastSt == st and (lo ~= lastLo or hi ~= lastHi) then
        check(false, string.format('%s: money appeared or vanished: %d cents', top and top[1], (hi - lastHi) * 1000000000 + lo - lastLo))
      end
      lastSt, lastLo, lastHi = st, lo, hi
    end
    local function look()
      cash()
      timed('on_draw', on_draw, fake, canvas)
      check(not S.err, lang .. ' ' .. tostring(S.U.stack[#S.U.stack] and S.U.stack[#S.U.stack][1]) .. ': ' .. tostring(S.err)); S.err = nil
      draws = draws + 1
      if canvas.issued() > most then most = canvas.issued() end
      check(canvas.issued() <= 1024, 'more than 1024 drawing commands: ' .. canvas.issued())
      local top = S.U.stack[#S.U.stack]
      seen[top and top[1] or '?'] = true
      for _, op in ipairs(canvas.ops()) do
        if op[1] == 'T' then
          local s = op[6]
          check(not s:find('\11', 1, true), 'a text mark on the screen: ' .. s)
          check(not (s:find('‹', 1, true) or s:find('›', 1, true) or s:find('−', 1, true)), 'a sign the reader has no glyph for: ' .. s)
          local w = fake.fonts:size(op[4]):measure(s)
          check(op[2] >= 0 and op[2] + w <= 482 and op[3] >= 0 and op[3] <= 790, string.format('%s: text off the screen at %d,%d width %d: %s', top and top[1], op[2], op[3], w, s))
          local typed = S.Create and (S.Create.edit or '') .. ((S.Create.p or {}).name or '') .. (S.st and S.st.hero and S.st.hero.name or '') or ''
          -- a name the walk typed stays in the hall of lives after the hero is gone: every one typed is remembered
          if typed ~= '' and not TYPED[typed] then TYPED[typed] = true; TYPED[#TYPED + 1] = typed end
          local known = false
          for _, n in ipairs(TYPED) do if n ~= '' and s:find(n, 1, true) then known = true end end
          if not S.ru and not s:find('Русский', 1, true) and not (top and top[1] == 'letter') and not typed:find('[\208\209]') and not known then check(not (s:find('\208[\144-\191]') or s:find('\209[\128-\143]')), 'Russian on the English screen: ' .. s) end
        elseif op[1] == 'R' then
          check(op[2] >= -4 and op[2] + op[4] <= 484 and op[3] >= 0 and op[3] + op[5] <= 800, (top and top[1] or '') .. ': a box off the screen')
        end
      end
      for _, h in ipairs(S.U.hits) do check(h[1] >= 0 and h[2] >= 0 and h[1] + h[3] <= 480 and h[2] + h[4] <= 800, string.format('%s: a button off the screen at %d,%d size %dx%d', top and top[1], h[1], h[2], h[3], h[4])) end
    end
    look()
    local r = SEED * 1000 + #lang + #bank
    local function rnd(n) r = r + 1; return S.hash(SEED, r, 9) % n + 1 end -- the same walk on 64-bit and on 32-bit Lua
    local lives = 0
    -- the screens before a life are looked at once by hand: the walk does not always find them
    S.Create.reroll()
    for _, name in ipairs{ 'creator', 'letter', 'face', 'world', 'code', 'origin' } do
      S.Create.edit = S.Create.edit or 'A'
      S.U.go(name); look()
      for k = 1, #S.U.hits, 3 do local h = S.U.hits[k]; if h and name ~= 'origin' and name ~= 'creator' and name ~= 'world' then timed('tap', on_input, fake, { type = 'touch', x = h[1] + 2, y = h[2] + 2 }); if S.U.stack[#S.U.stack][1] ~= name then break end; look() end end
    end
    S.U.home('start'); look()
    local memTop, memWhere = 0, '?'
    for tap = 1, TAPS do
      while true do local n = 0; timed('timer', function() n = fake.turn() end); if n == 0 then break end; look() end
      local hits = S.U.hits
      local top = S.U.stack[#S.U.stack][1]
      if top == 'creator' and S.st and S.st.hero and not S.st.hero.dead and tap > 30 then timed('key', on_input, fake, { type = 'key', key = 'back', phase = 'up' }) -- one life is enough for most of the walk
      elseif rnd(12) == 1 then
        -- a swipe: the finger goes down in one place and comes up in another
        local x, y = 60 + rnd(360), 150 + rnd(350)
        on_input(fake, { type = 'pointer', phase = 'down', x = x, y = y })
        timed('swipe on ' .. top, on_input, fake, { type = 'pointer', phase = 'up', x = x + rnd(400) - 200, y = y + rnd(400) - 200 })
      elseif #hits == 0 or rnd(40) == 1 then local k = ({ 'down', 'up', 'back' })[rnd(3)]; timed('key', on_input, fake, { type = 'key', key = k, phase = 'down' }); timed('key', on_input, fake, { type = 'key', key = k, phase = 'up' })
      else
        -- mostly go forward: "back" is one button of many, the night is rare
        local h = hits[rnd(#hits)]
        timed('tap on ' .. top, on_input, fake, { type = 'pointer', phase = 'up', x = h[1] + rnd(h[3]) - 1, y = h[2] + rnd(h[4]) - 1 })
      end
      look()
      if tap % 5 == 0 then -- what stays in memory once the garbage is gone, with the screen just drawn
        -- the test's canvas keeps a copy of every command of the frame; the reader's screen holds them outside Lua
        canvas:clear()
        local k = heap(S,fake)
        if k > memTop then memTop, memWhere = k, S.U.stack[#S.U.stack][1] end
      end
      if top == 'dead' then lives = lives + 1 end
      -- the rare screens are opened by hand: the way to another town, and the inside of a building
      if S.st and S.st.hero and not S.st.hero.dead and tap % 25 == 5 then
        local t = S.Hero.town()
        local to = rnd(#S.st.towns)
        if to ~= t.id then S.U.home('map'); S.U.go('trip', to); look() end
        local open = {}
        for i = 1, #t.plots do if S.Town.isOpen(t, i) then open[#open + 1] = i end end
        S.U.home('place'); S.U.go('spot', open[rnd(#open)]); look()
        for i = 1, #t.plots do local k = S.Town.at(t, i); if k and k.cap > 0 and S.Town.isOpen(t, i) and S.U.screens.house then S.U.home('place'); S.U.go('house', { t = t.id, i = i }); look(); break end end
        for _, name in ipairs{ 'people', 'family', 'journal' } do if S.U.screens[name] then S.U.home('deals'); S.U.go(name); look() end end
      end
      -- the walk must not stay on the first screens for ever
      if S.st and S.st.hero and not S.st.hero.dead and tap % 10 == 0 then
        local a = S.A.by[S.st.hero.home and S.st.hero.home.town == S.st.hero.town and 'sleep_home' or 'sleep_out']
        timed('night', S.A.run, a)
        if S.st.hero.dead then S.U.home('dead') else S.U.home(({ 'hero', 'map', 'place', 'deals', 'journal' })[rnd(5)]) end
        look()
      end
    end
    local names = {}
    for k in pairs(seen) do names[#names + 1] = k end
    table.sort(names)
    for _, need in ipairs{ 'start', 'creator', 'letter', 'face', 'world', 'code', 'origin', 'story', 'hero', 'cat', 'work', 'home', 'people', 'trip', 'place', 'spot', 'map', 'deals', 'journal', 'menu', 'family', 'house' } do check(seen[need], lang .. ': the walk never saw the screen ' .. need) end
    check(S.bankMode == bank, 'texts were read as ' .. tostring(S.bankMode) .. ', wanted ' .. bank)
    print(string.format('%s %s: %d taps, screens %s; most drawing commands %d; longest call %d thousand (%s); day %d; most memory %d KB (%s)', lang, bank, TAPS, #names, most, longest // 1000, where, S.st and S.st.day or 0, memTop, memWhere))
    -- Use the limit for this VM's pointer width (see heap.lua).
    local MEM_MAX = limit('ui')
    if MEM_MAX then check(memTop <= MEM_MAX, string.format('%s: memory %d KB over the budget of %d KB (%s)', lang, memTop, MEM_MAX, memWhere)) end
  end end
end
print(fails == 0 and 'ui OK' or 'ui FAILED: ' .. fails)
os.exit(fails == 0 and 0 or 1)
