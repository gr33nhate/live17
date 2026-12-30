-- What is kept of a life: the format, the numbers in it, its age (S.FORMAT, S.STEPS) and what must outlive an update.
-- SIM_PKG=<build> lua5.4 sim/tests/saves.lua [saves...]: the saves given are read as well.
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local failures = 0
local function check(ok, label) print(ok and 'PASS' or 'FAIL', label); if not ok then failures = failures + 1 end end
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 9 })
dofile(pkg .. '/index.lua')
on_load(fake)
local S = Sim
local function same(a, b)
  if math.type(a) ~= math.type(b) or type(a) ~= type(b) then return false end
  if type(a) ~= 'table' then return a == b end
  for k, v in pairs(a) do if not same(v, b[k]) then return false end end
  for k in pairs(b) do if a[k] == nil then return false end end
  return true
end
local function back(v) return same(v, S.parse(S.dump(v), 1)) end

-- 0. The first start is in English; Russian is kept once it is chosen
do
  local first = S.ru
  S.setLang(true); on_load(fake)
  local kept = S.ru
  S.setLang(false); on_load(fake)
  check(first == false and kept == true and S.ru == false, 'English first, Russian by choice')
end

-- 1. Every shape comes back as it was
do
  local edge = { 0, 1, 63, 64, 4095, 4096, 16777215, 16777216, -1, 2147483647, -2147483647 }
  local all = true
  for _, x in ipairs(edge) do
    for n = 1, 9 do local t = {}; for i = 1, n do t[i] = i == n and x or i end; all = all and back(t) and back({ a = t, b = t }) end
  end
  check(all, 'lists of numbers around every border')
  local m, c = '\11abc', '\11abd'
  check(back({ m, m }) and back({ m, c }) and back({ m, m, m }) and back({ { m, m }, { m, m } }) and back({ m .. ' ' .. c, m .. ' ' .. c }) and back({ m, m, k = 1 }), 'pairs of texts')
  check(back({ 'a', 'a', 1, 1, 'a', true, true, 'б"\\\n=', 'б"\\\n=', '@abc', '#26:', '' }), 'strings, repeats and signs of the format itself')
  check(back({}) and back({ {} }) and back({ [3] = 1, [-2] = { 1 } }) and back({ x = false, _y1 = 'z', ['a:b'] = 2 }), 'empty tables, gaps and names')
  local seed = 7
  local function r(n) seed = (seed * 16807 + 11) % 2147483647; return seed // 7 % n + 1 end
  local function any(d)
    local k = r(d > 3 and 6 or 9)
    if k == 1 then return r(2) == 1 elseif k == 2 then return r(5000) elseif k == 3 then return -r(100000000) elseif k == 4 then return m elseif k == 5 then return 'x' .. r(3)
    elseif k == 6 then return r(16777216) - 1 end
    local t = {}
    for i = 1, r(9) - 1 do t[i] = any(d + 1) end
    if r(2) == 1 then t['k' .. r(4)] = any(d + 1) end
    if r(4) == 1 then t[r(90) + 20] = any(d + 1) end
    return t
  end
  local ok = true
  for _ = 1, 3000 do ok = ok and back({ any(0) }) end
  check(ok, '3000 tables put together at random')
  check(not pcall(S.dump, { 1.5 }), 'a fraction is refused, not rounded')
  local s, cut = S.dump({ { 1, 2, 3, 4, 5, 6, 7 }, { m, m }, 'text' }), true
  for i = 1, #s - 1 do if pcall(S.parse, s:sub(1, i), 1) then cut = false end end
  check(cut, 'a text cut anywhere is refused')
end

-- 2. A real life: only whole numbers of 32 bits, names of fields and texts
S.Create.reroll()
S.Create.p.age, S.Create.size = 17, 3
S.begin(1910, nil, S.Create.p, 4, '777', 1)
for _ = 1, 300 do if fake.turn() == 0 then break end end
S.Story.choose(1)
S.U.home('hero')
local function kinds(t, path, bad)
  for k, v in pairs(t) do
    local p = path .. '.' .. tostring(k)
    if type(v) == 'table' then kinds(v, p, bad)
    elseif type(v) == 'number' then if math.type(v) ~= 'integer' or v > 2147483647 or v < -2147483647 then bad[#bad + 1] = p .. '=' .. v end
    elseif type(v) == 'string' and not utf8.len(v) then bad[#bad + 1] = p .. ' is not a text'
    elseif type(v) == 'function' or type(v) == 'userdata' then bad[#bad + 1] = p .. ' ' .. type(v) end
  end
  return bad
end
local bad = kinds(S.st, 'st', {})
check(#bad == 0, 'numbers of a new life fit the reader ' .. table.concat(bad, ' ', 1, math.min(#bad, 5)))
check(S.save(), 'the life is written')
local file = S.saved()
check(file:sub(1, 3) == 'S2{' and S.st.v == S.FORMAT, 'it carries the number of its format')
local before = S.dump(S.st)
check(S.load() and S.dump(S.st) == before, 'and is read back the same')

-- 3. The diary keeps numbers of texts, and reads in every language
do
  S.Press.note('life', { 'Проверка: {1}.', 'A check: {1}.' }, 0, S.Town.pair(S.Hero.town()))
  assert(S.save() and S.load())
  local e = S.st.diary[#S.st.diary]
  local ru, en, zh, es = S.Press.line(e, 'ru'), S.Press.line(e, 'en'), S.Press.line(S.st.diary[1], 'zh'), S.Press.line(S.st.diary[1], 'es') -- a text of the game: the one above is not in the banks
  check(ru:find('^Проверка: ') and en:find('^A check: ') and not en:find('[\128-\255]') and zh:find('[\228-\233]') and not zh:find('%a%a')
    and es:find('%a%a') and not es:find('[\208\209]') and es ~= S.Press.line(S.st.diary[1], 'en'), 'a line of the diary in four languages')
  local plain = 0
  for _, l in ipairs(S.st.diary) do if #l > 4 or type(l[3]) ~= 'string' or l[3]:sub(1, 1) ~= '{' then plain = plain + 1 end end
  check(plain == 0, 'no line is written out')
end

-- 4. A life of an older format is brought up step by step; one of a newer format is left alone
do
  local cash = S.st.hero.cash
  assert(S.save())
  local old = S.saved()
  S.FORMAT = 3
  S.STEPS[1] = function(st) st.trail = 'one' end
  S.STEPS[2] = function(st) st.trail = st.trail .. ' two' end
  check(S.load() and S.st.v == 3 and S.st.trail == 'one two' and S.st.hero.cash == cash, 'two steps in their order')
  check(S.save() and S.load() and S.st.trail == 'one two', 'the steps are not taken again')
  check(S.restore(old) and S.st.trail == 'one two', 'a slot of the older format opens')
  assert(S.save())
  local a, b = fake.files['sim.txt'], fake.files['simb.txt']
  S.FORMAT, S.STEPS, S.noRoom = 1, {}, nil
  check(not S.load() and S.noRoom, 'a newer life is not opened, and the player is told')
  check(fake.files['sim.txt'] == a and fake.files['simb.txt'] == b, 'it is not spoiled')
  local newer = a:match('[,{]v=3[,}]') and a or b
  check(newer:match('[,{]v=3[,}]') and not S.restore(newer) and fake.files['sim.txt'] == a and fake.files['simb.txt'] == b, 'nor from a slot')
  S.st.v, S.st.trail = 1, nil
end

-- 5. A file of the time before the format had a number is no life at all, and does not stop a new one
do
  S.forget()
  fake.files['sim.txt'] = 'S1{v=3,day=1}\n#5'
  fake.files['simhead.txt'] = '{name="Old",age=20,year=1920}'
  check(not S.saveTitle() and not S.load(), 'a life of a test version is not offered')
  check(S.save() and S.load(), 'and a new one is written over it')
end

-- 6. Saves given by name
for i = 1, #arg do
  local f = assert(io.open(arg[i])); local s = f:read('a'); f:close()
  local st = S.parse(s:match('^S%d(.*)$'):gsub('\n.*$', ''), 1)
  local out = kinds(st, 'st', {})
  local size, marks = #S.dump(st), 0
  check(back(st) and #out == 0, arg[i]:match('[^/]+$') .. ' ' .. size .. ' bytes ' .. table.concat(out, ' ', 1, math.min(#out, 5)))
end
print('Failed checks', failures)
os.exit(failures > 0 and 1 or 0)
