-- The body as one record: every part of the hero and what state it is in. Everything that hurts a part for good,
-- every illness of a part, every question "can he do this" goes through here.
-- h.body[part] = level (0 is sound; the levels of each part are below), h.aid[part] = an aid that makes up for it
-- (glasses, an artificial arm or leg, a hearing horn). A part missing from h.body is sound.
-- Body.able(h, what) answers nil or why not, for: see, drive, cycle, heavy, stand, hear, army, fight.
-- The old traits (blind, eye, leg, arm, lame, deaf, lungs) are read once into the body and then cleared.
local S = Sim
local L, F = S.L, S.F
local Hero = S.Hero
local Body = {}
S.BodyParts = Body

-- the parts: name, the words for each level, what the level takes from the qualities ({stat, minus, ...}), and
-- whether an aid makes the part work as sound (the name of the aid)
local PARTS = {
  { id = 'eyes', n = {'Глаза','Eyes'}, lv = { {'видят хорошо','see well'}, {'видят плохо','poor sight'}, {'один глаз','one eye'}, {'слепота','blind'} },
    st = { {}, {}, { 6, 2 }, { 6, 3 } }, aid = { 2, {'очки','glasses'} } },
  { id = 'ears', n = {'Уши','Ears'}, lv = { {'слышат','hear well'}, {'тугоухость','hard of hearing'}, {'глухота','deaf'} }, st = { {}, {}, {} }, aid = { 2, {'слуховой аппарат','a hearing aid'} } },
  { id = 'arms', n = {'Руки','Arms'}, lv = { {'здоровы','sound'}, {'рука плохо слушается','a stiff arm'}, {'нет руки','a lost arm'} }, st = { {}, { 3, 1 }, { 1, 2, 3, 2 } }, aid = { 2, {'протез','an artificial arm'} } },
  { id = 'legs', n = {'Ноги','Legs'}, lv = { {'здоровы','sound'}, {'хромота','a limp'}, {'нет ноги','a lost leg'} }, st = { {}, { 3, 1 }, { 3, 2, 2, 1 } }, aid = { 2, {'протез','an artificial leg'} } },
  { id = 'back', n = {'Спина','Back'}, lv = { {'здорова','sound'}, {'больная спина','a bad back'} }, st = { {}, {} } },
  { id = 'lungs', n = {'Лёгкие','Lungs'}, lv = { {'здоровы','sound'}, {'слабые','weak'}, {'хроническая болезнь лёгких','chronic lung disease'} }, st = { {}, {}, { 2, 1 } } },
  { id = 'heart', n = {'Сердце','Heart'}, lv = { {'здорово','sound'}, {'слабое','weak'} }, st = { {}, {} } },
  { id = 'stomach', n = {'Желудок','Stomach'}, lv = { {'здоров','sound'}, {'слабый','delicate'} }, st = { {}, {} } },
  { id = 'appendix', n = {'Аппендикс','Appendix'}, lv = { {'на месте','in place'}, {'удалён','removed'} }, st = { {}, {} } },
}
local BY = {}
for i, p in ipairs(PARTS) do BY[p.id] = p end
Body.PARTS = PARTS
-- the illnesses of 82_body and the part each one sits in
Body.AIL = { heart = 'heart', tb = 'lungs', ulcer = 'stomach', back = 'back', copd = 'lungs', sugar = 'blood', tumor = 'any' }

local function rec(h)
  h = h or S.st.hero
  local b = h.body
  if not b then b = {}; h.body = b end
  h.aid = h.aid or {}
  -- the traits of before (a fate, a save of an older build): read into the body and cleared
  local t = h.traits
  if t and (t.blind or t.eye or t.leg or t.arm or t.lame or t.deaf or t.lungs) then
    if t.blind then b.eyes = 3 elseif t.eye then b.eyes = math.max(b.eyes or 0, 2) end
    if t.leg then b.legs = 2; if t.leg == 2 then h.aid.legs = true end elseif t.lame then b.legs = math.max(b.legs or 0, 1) end
    if t.arm then b.arms = 2; if t.arm == 2 then h.aid.arms = true end end
    if t.deaf then b.ears = 2 end
    if t.lungs then b.lungs = math.max(b.lungs or 0, 1) end
    t.blind, t.eye, t.leg, t.arm, t.lame, t.deaf, t.lungs = nil, nil, nil, nil, nil, nil, nil
  end
  return b
end
Body.rec = rec
local function part(id) return BY[id] end
-- the level of a part, 0 when sound
function Body.get(h, id) return rec(h)[id] or 0 end
-- the level as it works: an aid makes up for it
function Body.works(h, id)
  local v = Body.get(h, id)
  local p = part(id)
  if v > 0 and p.aid and h.aid and h.aid[id] and v <= p.aid[1] then return 0 end
  return v
end
-- a part changes for good. Worse only, unless cure is set. Answers true when it changed
function Body.set(h, id, lv, cure)
  local b = rec(h)
  local old = b[id] or 0
  if lv == old or (lv < old and not cure) then return false end
  local p = part(id)
  local st = p.st
  -- what the old level took is given back, what the new one takes is taken
  for _, s in ipairs({ { st[old + 1], 1 }, { st[lv + 1], -1 } }) do
    local d = s[1]
    for i = 1, #d, 2 do h.stats[d[i]] = S.clamp(h.stats[d[i]] + s[2] * d[i + 1], 1, 10) end
  end
  b[id] = lv > 0 and lv or nil
  -- an aid that worked gave the qualities back: the change counts from the sound part
  if h.aid and h.aid[id] then
    local p2 = part(id)
    if p2.aid and old > 0 and old <= p2.aid[1] then local d = st[old + 1]; for i = 1, #d, 2 do h.stats[d[i]] = S.clamp(h.stats[d[i]] - d[i + 1], 1, 10) end end
    if lv > (p2.aid and p2.aid[1] or 0) or lv < old then h.aid[id] = nil
    else local d = st[lv + 1]; for i = 1, #d, 2 do h.stats[d[i]] = S.clamp(h.stats[d[i]] + d[i + 1], 1, 10) end end
  end
  return true
end
-- the hero gets an aid for a part: in the game it works as the part itself, so the qualities the level took come back
function Body.give(h, id)
  rec(h)
  if h.aid[id] then return end
  h.aid[id] = true
  local p, v = part(id), Body.get(h, id)
  if p.aid and v > 0 and v <= p.aid[1] then
    local d = p.st[v + 1]
    for i = 1, #d, 2 do h.stats[d[i]] = S.clamp(h.stats[d[i]] + d[i + 1], 1, 10) end
  end
end
function Body.name(id) return part(id).n end
function Body.word(h, id) local p = part(id); return p.lv[Body.get(h, id) + 1] end
function Body.aidName(id) local p = part(id); return p.aid and p.aid[2] end

-- what the hero can do with this body: nil or why not
local NO = {
  see = {'Нужно хорошее зрение.','It needs good eyesight.'}, hear = {'Нужен слух.','It needs hearing.'},
  arm = {'Нужны обе руки.','It needs both hands.'}, leg = {'Нужны здоровые ноги.','It needs sound legs.'},
  back = {'С больной спиной тяжести не носят.','A bad back carries no loads.'}, lungs = {'Лёгкие не выдержат.','The lungs will not stand it.'},
  heart = {'Сердце не выдержит.','The heart will not stand it.'},
}
local function no(k) return S.T(NO[k]) end
function Body.able(h, what)
  h = h or S.st.hero
  local eyes, ears, arms, legs = Body.works(h, 'eyes'), Body.works(h, 'ears'), Body.works(h, 'arms'), Body.works(h, 'legs')
  if what == 'see' then return eyes >= 3 and no('see') or nil
  elseif what == 'hear' then return ears >= 2 and no('hear') or nil
  elseif what == 'drive' then   -- a car or a motorbike: one good eye will do, two hands and a leg
    if eyes == 1 or eyes >= 3 then return no('see') end
    if arms >= 2 then return no('arm') end
    if legs >= 2 then return no('leg') end
  elseif what == 'cycle' then   -- a bicycle
    if eyes >= 3 then return no('see') end
    if legs >= 1 then return no('leg') end
  elseif what == 'heavy' then   -- the labourer's work: on one's feet with loads all day
    if eyes >= 3 then return no('see') end
    if arms >= 2 then return no('arm') end
    if legs >= 2 then return no('leg') end
  elseif what == 'stand' then return legs >= 2 and no('leg') or nil
  elseif what == 'army' then    -- the draft board looks at everything
    if Body.get(h, 'eyes') >= 2 then return no('see') end
    if ears >= 2 then return no('hear') end
    if arms >= 1 then return no('arm') end
    if legs >= 1 then return no('leg') end
    if Body.get(h, 'lungs') >= 2 then return no('lungs') end
    if Body.get(h, 'heart') >= 1 then return no('heart') end
  elseif what == 'fight' then   -- the ring
    if Body.get(h, 'eyes') >= 2 then return no('see') end
    if arms >= 1 then return no('arm') end
    if legs >= 1 then return no('leg') end
    if Body.get(h, 'heart') >= 1 then return no('heart') end
  end
end
-- anything lasting at all
function Body.marked(h)
  rec(h)
  for _, id in ipairs({ 'eyes', 'ears', 'arms', 'legs' }) do if Body.works(h, id) >= (id == 'eyes' and 2 or 1) then return true end end
  return false
end
-- the lines of the body for the health page: the part, its state (and the aid)
function Body.lines(h)
  local out = {}
  for _, p in ipairs(PARTS) do
    local id = p.id
    local v = Body.get(h, id)
    local w = S.T(p.lv[v + 1])
    if v > 0 and p.aid and h.aid and h.aid[id] then w = w .. ' (' .. S.T(p.aid[2]) .. ')' end
    out[#out + 1] = { S.T(p.n), w, v > 0 }
  end
  return out
end
-- what the body closes, said in a line: driving, heavy work, the army...
local WHAT = { { 'drive', {'водить машину','driving a car'} }, { 'cycle', {'велосипед','a bicycle'} }, { 'heavy', {'тяжёлую работу','heavy work'} },
  { 'army', {'службу в армии','the army'} }, { 'fight', {'ринг','the ring'} }, { 'see', {'работу, где нужны глаза','work that needs eyes'} } }
function Body.closed(h)
  local out = {}
  for _, w in ipairs(WHAT) do if Body.able(h, w[1]) then out[#out + 1] = S.T(w[2]) end end
  return table.concat(out, ', ')
end

-- ------------------------------------------------------------------ what the years and the work do to the parts
-- of a thousand a year
local function chance(n) return S.rnd(1000) <= n end
local DUST = { mine = true, plant = true, factory = true, sawmill = true }
S.on('year', function()
  local h = S.st and S.st.hero
  if not h or h.dead then return end
  local a = Hero.age()
  local news = function(p) S.news(p, 0) end
  -- the eyes tire with the years: reading needs glasses
  if a >= 40 and Body.get(h, 'eyes') == 0 and chance(a >= 55 and 120 or 60) then
    Body.set(h, 'eyes', 1); news({ 'Буквы стали расплываться: глаза видят хуже. Помогут очки, их подбирают у врача.', 'The letters have started to swim: your sight is failing. Glasses will help; a doctor fits them.' })
  end
  if a >= 60 and Body.get(h, 'ears') == 0 and chance(a >= 72 and 90 or 40) then
    Body.set(h, 'ears', 1); news({ 'Вы стали переспрашивать: слух уже не тот.', 'You have started asking people to repeat themselves: your hearing is going.' })
  end
  -- dust of a works or a mine, years of it, and weak lungs: the lungs give up for good
  local job = h.job
  local k = job and S.Town.at(S.st.towns[job.town], job.plot)
  local dusty = k and DUST[k.id]
  if a >= 45 and Body.get(h, 'lungs') < 2 and chance((dusty and 25 or 4) * (Body.get(h, 'lungs') + 1)) then
    Body.set(h, 'lungs', 2); news({ 'Одышка не проходит: врачи говорят о хронической болезни лёгких. Это надолго.', 'The breathlessness stays: the doctors speak of a chronic lung disease. It is for good.' })
  end
end)
-- pneumonia: winter, weak lungs, old age; before 1940 there is nothing to treat it with but care
S.on('week', function()
  local h = S.st and S.st.hero
  if not h or h.dead or h.ill or h.jail or not S.winter() then return end
  local a, lungs = Hero.age(), Body.get(h, 'lungs')
  local odds = 3 * (lungs + 1) * (a >= 65 and 4 or a <= 5 and 2 or 1) * (h.home and 1 or 3)
  if S.rnd(10000) > odds then return end
  h.ill = { sev = 2, days = 0, len = 10, k = 'pneu' }
  Hero.fx({ health = -math.min(12, math.max(0, h.health - 10)) }, 'ill')
  S.news({ 'Воспаление лёгких: жар, кашель, больно дышать. Нужен врач.', 'Pneumonia: fever, a cough, it hurts to breathe. You need a doctor.' }, 0)
  if lungs == 0 and S.rnd(10) == 1 then Body.set(h, 'lungs', 1) end
end)

-- ------------------------------------------------------------------ aids: glasses and an ear trumpet, at the doctor's
function Body.aids(b, t)
  local h = S.st.hero
  for _, a in ipairs({ { 'eyes', 1, 300, {'Подобрать очки','Get glasses fitted'} }, { 'ears', 2, 400, {'Слуховой аппарат','A hearing aid'} } }) do
    local id = a[1]
    local v = Body.get(h, id)
    if v >= 1 and v <= a[2] and not (h.aid and h.aid[id]) then
      local sum = S.px(a[3])
      b[#b + 1] = { 'b', S.T(a[4]), function()
        if h.cash < sum then return S.note(L('Не хватает денег.', 'Not enough money.')) end
        S.pay('hero', { t.id, 'biz' }, sum, 'care')
        Body.give(h, id)
        S.note(id == 'eyes' and L('Мир снова резкий. Очки вы теперь ищете на лбу.', 'The world is sharp again. Now you look for your glasses on your forehead.')
          or L('Аппарат свистит, если подойти к печке, зато разговоры снова слышны.', 'The aid whistles near the stove, but you can hear the talk again.'))
      end, S.money(sum), h.cash < sum and L('Не хватает денег.', 'Not enough money.') or nil }
    end
  end
end
-- the words of a part at a level, as a pair: «Ноги: хромота»
function Body.PARTS_WORD(id, lv)
  local p = BY[id]
  return { p.n[1] .. ': ' .. p.lv[lv + 1][1], p.n[2] .. ': ' .. p.lv[lv + 1][2] }
end
