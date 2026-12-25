-- 0.41. The texts added against repeats: outcomes of the 350 situations, other words for frequent pages, and the plots.
local pkg = os.getenv('SIM_PKG') or 'sim/pkg'
dofile('sim/tests/strict.lua')
local fake = dofile('sim/tests/fake.lua')({ timers = true, seed = 5 })
dofile(pkg .. '/index.lua')
on_load(fake)
local S = Sim
local bad = 0
local function check(ok, ...) if not ok then bad = bad + 1; print('BAD', ...) end end
local function idle() for _ = 1, 400 do if fake.turn() == 0 then return end end error('timer loop') end
local ru0 = S.ru
-- a text in the language of the game now: a real one, with no signs the reader has no glyph for
local function text(where, p)
  local s = S.T(p)
  check(#s > 3 and not s:find('\11'), where, 'empty or not read', s)
  check((s:find('[\208\209]') ~= nil) == S.ru, where, 'wrong language', s)
  check(not s:find('−', 1, true) and not s:find('‹', 1, true) and not s:find('›', 1, true) and not s:find('(а)', 1, true), where, s)
  return s
end
local out, keys = S.Incidents.out, 0
check(out.n == 350 and S.Incidents.deck.n == 350, 'rows', out.n)
for _, ru in ipairs { true, false } do
  S.setLang(ru)
  -- 1. every situation has its two endings, the second answer and what comes of it
  local seen = {}
  for id = 1, 350 do
    local r = out:get(id)
    check(#r == 4, id, 'needs four texts')
    for k, p in ipairs(r) do
      local s = text(id .. '/' .. k, p)
      check(not seen[s], id, 'the same as', seen[s]); seen[s] = id
    end
  end
  -- 2. other words for the pages that come most often
  keys = 0
  for _, key in ipairs { 'hc_field', 'hc_lathe', 'hc_order', 'care_1', 'care_2', 'care_3', 'care_4', 'wk_e1', 'wk_e2', 'wk_e3', 'wk_e4', 'wk_e5',
    'wk_e6', 'wk_e7', 'wk_e8', 'wk_e9', 'wk_j1', 'wk_j2', 'wk_j3', 'wk_j4', 'wev_flood', 'wev_harvest', 'wev_epidemic', 'wev_strike',
    'wev_building', 'wev_fair', 'wev_crisis', 'wev_boom', 'war_old', 'f_kin_parcel', 'f_kin_help', 'sw_6', 'sw_7' } do
    local l = S.WORDS:get(key)
    check(l and #l > 0, key, 'is missing')
    if l then
      keys = keys + 1
      for _, p in ipairs(l) do text(key, p) end
    end
  end
end
S.setLang(true)
local function life(origin, age)
  S.Create.reroll()
  S.Create.p.age, S.Create.size, S.Create.level = age or 30, 1, 2
  S.begin(1920, 2, S.Create.p, origin, '4242', 1)
  idle()
  return S.st.hero, S.st
end
local h, st = life(1)
for _, key in ipairs { 'hc_field', 'care_4' } do
  local base, was, n = { 'основа', 'base' }, {}, #S.WORDS:get(key) + 1
  for _ = 1, n do
    local a = {}
    local p = S.vary(key, base, a)
    check(S.vary(key, base, a) == p or S.T(S.vary(key, base, a)) == S.T(p), key, 'changes while it is read')
    check(not was[S.T(p)], key, 'came back too soon'); was[S.T(p)] = true
  end
  check(S.vary(key, base, {})[1] == 'основа', key, 'does not begin anew')
end
-- 3. parents are older than their child by as much as parents are, whatever the age of the hero
for _, age in ipairs { 17, 30, 45, 56 } do
  for o = 1, #S.Story.ORIGINS do
    h = life(o, age)
    for _, p in ipairs(h.pp) do
      if p.kin == 1 or p.kin == 2 then check(p.age - age >= 21 and p.age <= 86, 'origin ' .. o, 'hero ' .. age, 'parent ' .. p.age) end
    end
    if S.Story.ORIGINS[o].id == 'debt' then for _, p in ipairs(h.pp) do check(p.kin ~= 2, 'the father who left the debt is alive') end end
  end
end
-- 4. a chapter speaks of what was chosen before
h, st = life(1)
local s = st.story
s.ch, s.pend, s.cid = 3, true, 1
local words = {}
for _, n in ipairs { 0, 1, 2 } do
  s.n = n > 0 and n or nil
  local t = ''
  for _, b in ipairs(S.U.screens.chapter and S.U.screens.chapter() or S.U.screens.story and S.U.screens.story() or {}) do if b[1] == 't' then t = t .. b[2] end end
  words[t] = true
end
local kinds = 0
for _ in pairs(words) do kinds = kinds + 1 end
print('texts of the last chapter by the earlier choice', kinds)
-- 5. the turning points stay with the life and come in the order of the years
for i, k in ipairs { 'home', 'wed', 'kid', 'kid', 'kid', 'kid', 'mayor' } do st.day = st.day + 100; S.Bio.mile(k, { 'Имя' .. i, 'Name' .. i }) end
local l = S.Bio.miles(4)
check(#l == 4 and #h.miles == 6, 'turning points', #l, #h.miles)
for i = 2, #l do check(l[i][1] >= l[i - 1][1], 'order of the years') end
for _, e in ipairs(l) do check(S.T({ e[2], e[3] }):find('Имя'), e[2], e[3]) end
S.setLang(ru0)
print(keys .. ' banks of other words')
print(bad == 0 and 'words OK' or 'words: ' .. bad .. ' problems')
os.exit(bad == 0 and 0 or 1)
