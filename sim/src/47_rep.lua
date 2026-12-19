-- What the circles of society think of the hero (0.29.0): ten groups, each -100..100. One deed can please one group
-- and anger another. Word travels slowly: what the hero did reaches a group three weeks later (sooner for the famous),
-- and a deed nobody saw never reaches it (the scenes decide that).
-- What it gives: hiring and promotion in the group's buildings, the court (police and officials), the first
-- regard of a new acquaintance, checks that lean on a group (43_rpg).
-- State: h.rep = { [group] = n }, h.repq = { { group, n, day } } (word on its way).
local S = Sim
local L, Self, Town = S.L, S.Self, S.Town
local clamp = S.clamp
local Rep = {}
S.Rep = Rep
Rep.G = { 'workers', 'biz', 'police', 'crime', 'gov', 'intel', 'army', 'med', 'church', 'press' }
Rep.NAME = { workers = {'Рабочие','Workers'}, biz = {'Предприниматели','Business people'}, police = {'Полиция','Police'}, crime = {'Преступный мир','The underworld'},
  gov = {'Чиновники','Officials'}, intel = {'Интеллигенция','Intelligentsia'}, army = {'Военные','The military'}, med = {'Медики','Doctors'},
  church = {'Духовенство','Clergy'}, press = {'Пресса','The press'} }
Rep.GIVES = { workers = {'помощь в найме, поддержка в спорах','help getting hired, support in disputes'}, biz = {'контракты и сделки','contracts and deals'},
  police = {'снисхождение в суде, доверие','leniency in court, trust'}, crime = {'защита и тёмные связи','protection and dark connections'},
  gov = {'должности, разрешения, суд','posts, permits, the court'}, intel = {'учёба, научные знакомства','study, learned acquaintances'},
  army = {'поддержка сослуживцев','support of comrades'}, med = {'консультации, лечение','advice, treatment'},
  church = {'поддержка общины','support of the parish'}, press = {'публичность и влияние','publicity and influence'} }
-- whose building it is
local OF = { farm = 'workers', fishery = 'workers', sawmill = 'workers', mine = 'workers', workshop = 'workers', factory = 'workers', plant = 'workers',
  station = 'workers', depot = 'workers', port = 'workers', fire = 'workers', bath = 'workers', park = 'workers', stadium = 'workers',
  market = 'biz', shop = 'biz', store = 'biz', tavern = 'biz', cafe = 'biz', restaurant = 'biz', inn = 'biz', bank = 'biz', offices = 'biz',
  police = 'police', court = 'gov', townhall = 'gov', post = 'gov', school = 'intel', college = 'intel', university = 'intel', library = 'intel',
  theatre = 'intel', cinema = 'intel', club = 'intel', clinic = 'med', hospital = 'med', pharmacy = 'med', church = 'church', paper = 'press' }
function Rep.of(kindId) return OF[kindId] end
function Rep.at(t, plot) local k = t and plot and plot > 0 and Town.at(t, plot); return k and OF[k.id] end
function Rep.get(g) local r = S.st.hero.rep; return r and r[g] or 0 end
-- now: at once (the deed was public); otherwise the word arrives later
function Rep.add(g, n, now)
  local h = S.st.hero
  if not h or n == 0 or not Rep.NAME[g] then return end
  if not now then
    local fm = h.fame and h.fame[h.town] or 0
    if fm < 50 then h.repq = h.repq or {}; table.insert(h.repq, { g, n, S.st.day }); if #h.repq > 24 then table.remove(h.repq, 1) end; return end
  end
  h.rep = h.rep or {}
  h.rep[g] = clamp((h.rep[g] or 0) + n, -100, 100)
  Self.touch()
end
-- deeds and the circles that hear of them
local DEED = { honest = { 'police', 1, 'crime', -1 }, crook = { 'police', -2, 'crime', 2, 'biz', -1 }, kind = { 'church', 2, 'workers', 1 },
  cruel = { 'workers', -2, 'church', -2, 'crime', 1 }, brave = { 'army', 1, 'workers', 1 }, coward = { 'army', -2 },
  generous = { 'church', 2, 'workers', 1 }, greedy = { 'workers', -1, 'church', -1, 'biz', 1 }, diligent = { 'biz', 1, 'workers', 1 },
  lazy = { 'biz', -1 }, loyal = { 'workers', 1 }, faithless = { 'workers', -2, 'biz', -1 }, modest = { 'church', 1 }, vain = { 'intel', -1 } }
local mark0 = Self.mark
function Self.mark(k, n)
  mark0(k, n)
  local d = DEED[k]
  n = n or 1
  if d and n > 0 then for i = 1, #d, 2 do Rep.add(d[i], d[i + 1] * n) end end
end
-- every week: the word on its way arrives; once a month the circles the hero lives among know him a little better
S.on('week', function()
  local st = S.st
  local h = st.hero
  if not h or h.dead then return end
  local q = h.repq
  if q then
    for i = #q, 1, -1 do if st.day - q[i][3] >= 21 then local e = table.remove(q, i); Rep.add(e[1], e[2], true) end end
  end
  if st.day % 28 >= 7 then return end
  local j = h.job
  local g = j and Rep.at(st.towns[j.town], j.plot)
  if g and Rep.get(g) < 40 then Rep.add(g, j.tier >= 3 and 2 or 1, true) end
  if j and j.tier >= 3 and Rep.get('workers') > -30 then Rep.add('workers', -1, true) end
  if Self.is('mayor') and Rep.get('gov') < 50 then Rep.add('gov', 2, true) end
  -- the press follows a name: it drifts toward half the fame in the hero's town
  local fm = h.fame and h.fame[h.town] or 0
  local p = Rep.get('press')
  if p < fm // 2 then Rep.add('press', 2, true) elseif p > fm // 2 + 5 then Rep.add('press', -1, true) end
  -- a record and a service are known once and for all
  local tr = h.traits or {}
  if tr.record and not h.repRec then h.repRec = true; Rep.add('police', -20, true); Rep.add('crime', 15, true); Rep.add('biz', -5, true) end
  if st.mil and st.mil.vet and not h.repVet then h.repVet = true; Rep.add('army', 20, true); Rep.add('gov', 5, true) end
end)
-- a word for the regard: the page and the scenes
function Rep.word(n)
  return n >= 60 and L('горой за вас', 'stand by you') or n >= 25 and L('уважают', 'respect you') or n >= 8 and L('относятся хорошо', 'think well of you')
    or n > -8 and L('безразличны', 'indifferent') or n > -25 and L('недолюбливают', 'dislike you') or n > -60 and L('не доверяют', 'distrust you') or L('враждебны', 'hostile')
end
-- hiring at a plot: the group of the building, and the people there who remember the hero (99_memory)
function Rep.hire(t, plot)
  local g = Rep.at(t, plot)
  local n = (g and Rep.get(g) // 5 or 0) - (S.Bio and S.Bio.penalty(S.st.hero,t) or 0)
  if S.Memory and S.Memory.atPlot then n = n + S.Memory.atPlot(t, plot) end
  return n
end
