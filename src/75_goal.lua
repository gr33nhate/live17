-- 75_goal.lua: three goals for a life, chosen by the player and never changed. Each goal reached is a gift to whoever goes on:
-- one point more of a trait they are born with, which also lifts how far that trait can grow. So growth is worth it twice
local V = App.V
local fl, min, max, round, clamp = App.math.fl, App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Hero, Items = V.World, V.Hero, V.Items
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end

local G = { s = { l = {}, d = {} } }; V.Goal = G
local function sum() return max(800, round(3000 * V.Civic.here() / 100) * 100) end
local function grown() local n = 0; for _, k in ipairs(V.Family.kids) do if V.Family.kidAge(k) >= 18 then n = n + 1 end end; return n end
local function craft(p) local b = 0; for c = 1, Hero.craftCount() do b = max(b, Hero.craftLevel(p, c)) end; return b end
local function fame() local b = 0; for _, f in pairs(V.Politics.fame or {}) do b = max(b, f) end; return b end
local function towns() local n = 0; for _ in pairs(V.Know.visited or {}) do n = n + 1 end; return n end
local function share() local b = 0; for _, q in ipairs(V.Stake and V.Stake.s.l or {}) do b = max(b, (q.dv + q.v) / max(1, q.p)) end; return max(b, G.s.sb or 0) end

-- id, name, what it asks, the trait the heir gets, progress 0..1 and a short count
G.LIST = {
  { id = 'cap', t = {'Капитал', 'Capital'}, x = {'Держать в кошельке ', 'Hold in your wallet '}, st = 6, f = function(p) local n = G.s.cap or sum(); return p.cash / n, V.money(p.cash) .. ' / ' .. V.money(n) end, sum = true },
  { id = 'home', t = {'Свой дом', 'A house of your own'}, x = {'Купить дом и жить в нём.', 'Buy a house and live in it.'}, st = 2, f = function(p) return p.housing == 'own' and 1 or 0 end },
  { id = 'firm', t = {'Своё дело', 'A business of your own'}, x = {'Год держать своё дело.', 'Keep a business of your own for a year.'}, st = 5, f = function() return (G.s.fw or 0) / 52, (G.s.fw or 0) .. L(' из 52 нед.', ' of 52 wk') end },
  { id = 'uni', t = {'Диплом', 'A diploma'}, x = {'Окончить университет.', 'Graduate from a university.'}, st = 4, f = function(p) return (p.edu or 1) >= 4 and 1 or ((p.edu or 1) - 1) / 3 end },
  { id = 'kids', t = {'Двое на ногах', 'Two on their feet'}, x = {'Вырастить двоих детей до восемнадцати.', 'Raise two children to eighteen.'}, st = 5, f = function() return grown() / 2, grown() .. ' / 2' end },
  { id = 'ace', t = {'Мастер', 'A master'}, x = {'Довести ремесло до шестидесяти.', 'Bring a craft to sixty.'}, st = 3, f = function(p) return craft(p) / 60, craft(p) .. ' / 60' end },
  { id = 'boss', t = {'Начальник', 'In charge'}, x = {'Стать руководителем или мэром.', 'Become an executive or a mayor.'}, st = 5, f = function() local j = V.Jobs.current; return (V.Politics.mayorCid or 0) > 0 and 1 or j and (j.tier or 1) / 4 or 0 end },
  { id = 'road', t = {'Дорога', 'The road'}, x = {'Побывать в десяти поселениях.', 'Visit ten settlements.'}, st = 2, f = function() return towns() / 10, towns() .. ' / 10' end },
  { id = 'fame', t = {'Имя', 'A name'}, x = {'Известность 50 хотя бы в одном городе.', 'Fame of 50 in at least one town.'}, st = 6, f = function() return fame() / 50, fame() .. ' / 50' end },
  { id = 'old', t = {'Долгий век', 'A long life'}, x = {'Дожить до семидесяти.', 'Live to seventy.'}, st = 1, f = function(p) return Hero.age(p) / 70, V.years(Hero.age(p)) end },
  { id = 'bet', t = {'Верная ставка', 'A sound bet'}, x = {'Чтобы доля в чужом деле вернула вдвое.', 'Have a share in another firm pay back twice.'}, st = 6, f = function() return share() / 2, string.format('×%.1f', share()) end },
  { id = 'clean', t = {'Чистое имя', 'A clean name'}, x = {'Дожить до пятидесяти без тюрьмы.', 'Reach fifty without prison.'}, st = 4, f = function(p) if G.s.dirty then return 0, L('сидели', 'jailed') end; return Hero.age(p) / 50, V.years(Hero.age(p)) end },
}
local BY = {}; for i, g in ipairs(G.LIST) do BY[g.id] = i end
function G.text(g) return T(g.x) .. (g.sum and V.money(G.s.cap or sum()) .. '.' or '') end
function G.chosen() return #G.s.l end
function G.done(id) return G.s.d[id] end

function G.take(i)
  local g = G.LIST[i]
  if not g or #G.s.l >= 3 then return false end
  for _, id in ipairs(G.s.l) do if id == g.id then return false end end
  return App.tx(function()
    G.s.l[#G.s.l + 1] = g.id
    if g.sum then G.s.cap = sum() end
    if (g.f(V.person)) >= 1 then G.s.l[#G.s.l] = nil; V.err = L('Это уже сделано: возьмите цель потруднее.', 'That is done already: take a harder goal.'); return false end
    V.log(L('Цель жизни', 'A life goal'), T(g.t) .. ': ' .. G.text(g))
    return true
  end)
end

local function week(p)
  if not p or not p.alive then return end
  if V.Biz and #V.Biz.firms > 0 then G.s.fw = (G.s.fw or 0) + 1 end
  if (V.EduLaw and V.EduLaw.prisonDays or 0) > 0 then G.s.dirty = true end
  G.s.sb = share()
  for _, id in ipairs(G.s.l) do
    local g = G.LIST[BY[id]]
    if g and not G.s.d[id] and g.f(p) >= 1 then
      G.s.d[id] = V.year
      local nm = Hero.statNames()[g.st]
      V.log(L('Цель достигнута', 'Goal reached'), T(g.t) .. '. ' .. L('Наследнику: ', 'For the heir: ') .. nm .. ' +1.')
      V.err = L('Цель жизни достигнута: ', 'A life goal reached: ') .. T(g.t) .. '. ' .. L('Тот, кто продолжит, родится сильнее: ', 'Whoever goes on is born stronger: ') .. V.lower(nm) .. ' +1.'
    end
  end
end

-- what the next one gets; called once the heir is made
function G.gifts()
  local o = {}
  for _, id in ipairs(G.s.l) do local g = G.LIST[BY[id]]; if g and G.s.d[id] then o[#o + 1] = g end end
  return o
end
function G.heir()
  local p, o = V.person, {}
  for _, g in ipairs(G.gifts()) do
    p.stats[g.st] = min(10, p.stats[g.st] + 1)
    o[#o + 1] = V.lower(Hero.statNames()[g.st]) .. ' +1 (' .. V.lower(T(g.t)) .. ')'
  end
  G.s = { l = {}, d = {} }
  if o[1] then V.log(L('Наследие', 'Legacy'), L('Цели прошлой жизни: ', 'Goals of the last life: ') .. table.concat(o, ', ') .. '.') end
end

local function draw()
  local p = V.person
  V.header(L('Цели жизни', 'Life goals'), L('выбрано ', 'chosen ') .. #G.s.l .. L(' из 3', ' of 3'))
  local y = 76
  for _, id in ipairs(G.s.l) do
    local g = G.LIST[BY[id]]
    local v, s = g.f(p)
    local d = G.s.d[id]
    V.card(8, y, 464, 84)
    V.bold(18, y + 6, T(g.t), 300, 20)
    V.text(318, y + 9, d and L('сделано в ', 'done in ') .. d or s or (fl(clamp(v, 0, 1) * 100) .. '%'), 146, 16)
    V.text(18, y + 33, G.text(g), 440, 16)
    V.box(18, y + 60, 300, 12); V.ink(20, y + 62, fl(296 * clamp(d and 1 or v, 0, 1)), 8)
    V.text(326, y + 57, '+1 ' .. V.lower(Hero.statNames()[g.st]), 140, 15)
    y = y + 92
  end
  if #G.s.l >= 3 then
    V.wrap(L('Цели не меняются. За каждую достигнутую тот, кто продолжит род, родится сильнее: +1 к свойству, и расти оно сможет выше.',
      'Goals do not change. For each one reached, whoever goes on is born stronger: +1 to a trait, and it can grow higher too.'), y + 8, 444, 21)
  else
    y = V.wrap(L('Выберите ещё ', 'Choose ') .. (3 - #G.s.l) .. L('. Сменить нельзя. Справа то, с чем родится наследник.', ' more. No changing later. On the right, what the heir is born with.'), y + 2, 444, 20) + 4
    local free = {}
    for i, g in ipairs(G.LIST) do local was; for _, id in ipairs(G.s.l) do was = was or id == g.id end; if not was then free[#free + 1] = i end end
    local per = max(1, fl((626 - y) / 64))
    local a, b = V.pager(630, #free, per)
    for n = a, b do
      local i = free[n]; local g = G.LIST[i]
      V.card(8, y, 464, 58, function() V.confirm(T(g.t) .. '?', G.text(g) .. L(' Цель нельзя будет сменить.', ' The goal cannot be changed.'), function() G.take(i) end, L('Взять', 'Take')) end)
      V.bold(18, y + 5, T(g.t), 220, 19)
      V.text(244, y + 8, '+1 ' .. V.lower(Hero.statNames()[g.st]), 196, 15)
      V.text(18, y + 31, G.text(g), 420, 15)
      V.bold(446, y + 14, '›', 22, 28)
      y = y + 64
    end
  end
  V.bottom(V.go('deals'))
end

App.reg('goal', {
  reset = function() G.s = { l = {}, d = {} } end,
  week_end = week,
  extra = function() return { s = G.s } end,
  setExtra = function(x) G.s = x.s or { l = {}, d = {} }; G.s.l, G.s.d = G.s.l or {}, G.s.d or {} end,
  deal_cards = function(cards)
    local n, d = #G.s.l, 0; for _ in pairs(G.s.d) do d = d + 1 end
    table.insert(cards, min(#cards + 1, 1), { n < 3 and L('Цели жизни: выбрать ', 'Life goals: choose ') .. (3 - n) or L('Цели жизни: достигнуто ', 'Life goals: reached ') .. d .. L(' из 3', ' of 3'), V.go('aims') })
  end,
  screens = { aims = draw },
})
