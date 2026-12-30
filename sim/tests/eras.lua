-- 0.43. Words of an age ('[1935:old|new]' in a text), pages that belong to their years, and the seventeen fates.
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake, canvas = dofile('sim/tests/fake.lua')({ timers = true, seed = 5 })
fake.files['simlang.txt'] = 'ru'
dofile(pkg .. '/index.lua')
on_load(fake)
local S = Sim
local bad, seen = 0, 0
local function check(ok, ...) if not ok then bad = bad + 1; if bad < 40 then print('BAD', ...) end end end
local function idle() for _ = 1, 400 do if fake.turn() == 0 then return end end error('timer loop') end
idle()
-- 1. the marks themselves
S.Create.reroll(); S.Create.p.age, S.Create.size = 30, 1
S.begin(1900, 2, S.Create.p, 1, '4242', 1); idle()
local st = S.st
local function at(y) st.y0 = y - st.day // 336 end
local mark = { 'на [1935:телеге|грузовике], [1920:а|б]', 'on a [1935:cart|lorry]' }
at(1934); check(S.T(mark) == 'на телеге, б', S.T(mark))
at(1935); check(S.T(mark) == 'на грузовике, б', S.T(mark))
at(1900); check(S.T(mark) == 'на телеге, а', S.T(mark))
-- 2. every text of the banks at both ends of the century: no mark is left on the page, no word out of its time
local OLD = { 'звозчик', 'телег', 'рактир ', 'рактире', 'писарь', 'очтмейстер', 'ородово', 'балаган', 'риказчик', 'возниц', 'кучер' }
-- told as stories, sold as antiques, or read only in years when they are true (the gates are checked below)
local GATED = { 'подала в суд на кучера', 'первые грузовики', 'Поддержать извозчиков', 'Извозчики смотрят ему', 'Тыква больше телеги' }
local HORSES = { [31] = 1, [33] = 1, [101] = 1, [188] = 1, [249] = 1, [252] = 1, [261] = 1, [317] = 1 }
local function read(where, s, y)
  seen = seen + 1
  check(not s:find('%[1%d%d%d:'), where, y, 'a mark is left', s)
  if y < 1990 or not S.ru then return end
  for _, w in ipairs(OLD) do
    if s:find(w, 1, true) then
      local known; for _, g in ipairs(GATED) do known = known or s:find(g, 1, true) end
      check(known, where, y, w, s)
    end
  end
end
local function walk(where, v, y, deep)
  if type(v) ~= 'table' or (deep or 0) > 9 then return end
  if #v == 2 and (type(v[1]) == 'string' or type(v[1]) == 'number') and type(v[2]) == type(v[1]) and (type(v[1]) == 'string' or v[1] < 0) then read(where, S.T(v), y); return end
  for k, x in pairs(v) do walk(where, x, y, (deep or 0) + 1) end
end
local n350 = S.Incidents.deck.n
for _, ru in ipairs { true, false } do
  S.setLang(ru)
  for _, y in ipairs { 1901, 1995 } do
    at(y)
    for id = 1, n350 do if y < 1955 or not HORSES[id] then walk('incident ' .. id, S.Incidents.deck:get(id), y); walk('outcome ' .. id, S.Incidents.out:get(id), y) end end
    for _, k in ipairs(S.K.list) do read('building', S.T(k.name), y) end
    for name, d in pairs(S.Scene.defs) do
      for _, key in ipairs { 't', 'x' } do if type(rawget(d, key)) == 'table' then walk('scene ' .. name, rawget(d, key), y) end end
    end
  end
end
-- 3. all the raw banks as the package keeps them: what S.L makes of each line
for _, lang in ipairs { 'ru', 'en', 'zh', 'es', 'pl','vi' } do
  S.setLang(lang)
  for i = 1, 60 do
    local f = io.open(pkg .. '/data/' .. lang .. i .. '.txt', 'rb')
    if f then
      for line in f:lines() do
        for _, y in ipairs { 1901, 1995 } do
          at(y)
          if line:find('[1', 1, true) then local s = S.L(line, line); check(not s:find('%[1%d%d%d:'), lang .. i, y, s:sub(1, 200)) end
        end
      end
      f:close()
    end
  end
end
S.setLang(true)
check(S.T(S.K.list[S.K.by.tavern].name) == 'Бар', 'the tavern of 1995')
at(1910); check(S.T(S.K.list[S.K.by.tavern].name) == 'Трактир', 'the tavern of 1910')
-- 4. the seventeen fates: eighteen beginnings, one of them plain; what is lived outlives the save
local O = S.Story.ORIGINS
check(#O == 18, 'beginnings', #O)
local ids = {}
for k = 2, #O do check(not ids[O[k].story], 'one story twice', O[k].story); ids[O[k].story] = true end
check(S.Story.lived() == 0, 'nothing lived yet')
local function title()
  S.U.stack = {}; S.U.go('start'); on_draw(fake, canvas); check(not S.err, S.err)
end
title()
S.Story.close({ id = O[1].story }); check(S.Story.lived() == 0, 'the plain life has no number')
S.Story.close({ id = O[3].story }); S.Story.close({ id = O[3].story }); check(S.Story.lived() == 1, 'counted once')
check(fake.files['fates.txt'] == O[3].story, 'the file', fake.files['fates.txt'])
S.forget(); check(fake.files['fates.txt'] == O[3].story, 'outlives the save')
title(); S.U.go('origin'); on_draw(fake, canvas); check(not S.err, S.err)
for k = 2, #O do S.Story.close({ id = O[k].story }) end
check(S.Story.lived() == 17, 'all lived', S.Story.lived()); title()
print('texts read', seen)
print(bad == 0 and 'eras OK' or 'eras FAILED ' .. bad)
os.exit(bad == 0 and 0 or 1)
