-- 57_habit.lua: less routine. A familiar page answered the same way three times settles itself from then on, in one line of the
-- weekly report. Everything is listed under Affairs, Habits, and a tap brings the question back
local V = App.V
local min, max, round, clamp = App.math.min, App.math.max, App.math.round, App.math.clamp
local L = V.L
local W, Scene, Hero, Jobs = V.World, V.Scene, V.Hero, V.Jobs
local dice = Scene.dice
local function T(v) return L(v[1], v[2]) end
local function now() return V.elapsed or 0 end
local H = { on = {}, seen = {}, no = {}, lines = {} }; V.Habit = H
local TIMES = 3

-- pages that come again and again and never change a life; the number is how many times the same answer makes a habit
local ROUTINE = { newyear = 3, thaw = 3, labour = 3, fires = 3, fair = 3, memory = 3, kin_help = 3, kin_parcel = 3, job_boss = 3, job_new = 3, job_idea = 3, job_feast = 3,
  quarrel = 3, peace = 3, leak = 2, mice = 2, orchard = 3, lodger = 2, guests = 3, k_letter = 3, partner_day = 3, hand_call = 3, hand_thanks = 3, trip_offer = 2, trip_end = 2,
  wall = 2, care_2 = 3, care_3 = 3, care_4 = 3, d_press = 3, d_plan = 3, d_hail = 3, d_cow = 3, d_case = 3, d_mother = 3, g_permit = 3 }
for k = 2, 13 do ROUTINE['fc_' .. k] = 2 end -- chance meetings with the same text; the first one brings new facts
for _, k in ipairs(Scene.names()) do if k:match('^q_') or k:match('^d_') then ROUTINE[k] = ROUTINE[k] or 2 end end -- small things in the street and at work
H.ROUTINE = ROUTINE
local WORLD = { strike = 1, epidemic = 1, harvest = 1, building = 1, fair = 1, flood = 1, crisis = 1, boom = 1 }
local function key(e) return e.k == 'trip_offer' and 'trip_offer:' .. e.a.k or e.k == 'trip_end' and 'trip_end:' .. (e.a.g or 1) or e.k end
local function say(s) H.lines[#H.lines + 1] = { now(), s }; if #H.lines > 8 then table.remove(H.lines, 1) end end
local function cut(s) return (s:gsub(' · .*$', '')) end -- sums change, the habit stays

-- the same answer once more: true when it has become a habit just now
function H.did(k, i, title, label, times)
  if H.off or H.no[k] or H.on[k] then return false end
  local s = H.seen[k]
  if s and s[1] == i then s[2] = s[2] + 1 else s = { i, 1 }; H.seen[k] = s end
  if s[2] < (times or TIMES) then return false end
  H.on[k] = { i, title, cut(label) }; H.seen[k] = nil; V.dirty = true
  return true
end
local NOTE = {'Дальше это решается само, одной строкой в итоге недели. Отменить: «Дела», «Привычки».','From now on this settles itself, in one line of the weekly report. To cancel: Affairs, Habits.'}
local function usable(e, i) return ROUTINE[e.k] and not (e.k == 'hand_call' and i == 1) and not (e.k:match('^care_') and i == #Scene.options(e)) end -- a game and a list of remedies need the hero
function H.scene(e, i)
  if H.busy or not usable(e, i) then return end
  local o = Scene.options(e)[i]
  if H.did(key(e), i, Scene.say(Scene.defs[e.k].t, e.a), o and Scene.say(o[1], e.a) or '', ROUTINE[e.k]) then e.r = e.r .. '\n' .. T(NOTE) end
end
-- a button under the result of a familiar page
function H.button(e, y)
  if H.off or not e.i or not usable(e, e.i) or H.on[key(e)] then return end
  local k, s = key(e), Scene.options(e)[e.i]
  if not s then return end
  V.btn(8, min(y, 640), 464, 54, L('Впредь решать так же, без вопроса', 'Always decide this way, do not ask'), function()
    App.tx(function() H.no[k] = nil; H.on[k] = { e.i, Scene.say(Scene.defs[e.k].t, e.a), cut(Scene.say(s[1], e.a)) }; H.seen[k] = nil; e.r = e.r .. '\n' .. T(NOTE); return true end)
  end)
end

-- a trip like all the others: no hotel, no journey on the screen, only what came of it
function H.trip(a, ask)
  local j, p = Jobs.current, V.person
  if not j then return nil end
  local m = a.m
  if ask and dice(12) <= (p.stats[5] or 5) + 1 then m = m + max(1, round(m * 0.6)) end
  local g = dice(12) <= ((p.stats[4] or 5) + (p.stats[3] or 5)) / 2 + 1 and 3 or dice(6) == 1 and 1 or 2
  local n = m * a.n + round(j.weeklyPay * ({ 0, 0.1, 0.25 })[g])
  local up = ({ 0, 1, 3 })[g] + (a.k == 'study' and g > 1 and 3 or 0)
  p.cash = p.cash + n; p.energy = max(0, p.energy - 12); p.mood = clamp((p.mood or 60) + g, 0, 100)
  if up > 0 then Hero.gainCraft(p, j.craftId or 3, up) end
  V.Trip.no = 0; V.Trip.count = V.Trip.count + 1
  return L('командировка в г. ', 'a trip to ') .. W.title(W.Cities()[a.c]) .. ', ' .. a.n .. L(' дн.: ', ' d: ') .. '+' .. V.dollars(n) .. (up > 0 and L(', навык +', ', skill +') .. up or '') .. (g == 1 and L(', без блеска', ', nothing special') or '')
end

local push = Scene.push
local function settle(e, h)
  local def = Scene.defs[e.k]
  local o = Scene.options(e)[h[1]]
  if not o then return false end
  local fx, p = o[2], V.person
  if type(fx) == 'table' and (fx.cash or 0) < 0 and -fx.cash > p.cash * 0.25 then return false end -- too dear today: the player decides
  local q, scr, err, after = Scene.q, V.screen, V.err, Scene.after
  local cash = p.cash
  Scene.q, H.busy = { e }, true
  local ok, r = pcall(Scene.choose, h[1])
  local more = Scene.q; Scene.q, H.busy = q, nil
  for _, x in ipairs(more) do if x ~= e then q[#q + 1] = x end end
  V.screen, V.err, Scene.after = scr, err, after
  if not ok or not r or not e.r then return false end
  local d = p.cash - cash
  say(Scene.say(def.t, e.a) .. ': ' .. V.lower(h[3]) .. (d ~= 0 and not h[3]:find('$', 1, true) and ' (' .. (d > 0 and '+' or '-') .. V.dollars(math.abs(d)) .. ')' or ''))
  return true
end
function Scene.push(k, a)
  local h = not H.off and ROUTINE[k] and H.on[key({ k = k, a = a or {} })]
  if not h or H.busy then return push(k, a) end
  local n = #Scene.q
  if not push(k, a) then return false end
  local e = Scene.q[n + 1]
  if not e then return true end
  if k == 'trip_offer' and h[1] <= 2 then local s = H.trip(e.a, h[1] == 2); if s then table.remove(Scene.q, n + 1); say(s); V.log(L('Командировка', 'Business trip'), s) end
  else table.remove(Scene.q, n + 1); if not settle(e, h) then table.insert(Scene.q, n + 1, e) end end
  return true
end

-- situations at work
local shift = Jobs.workShift
function Jobs.workShift(tempo)
  local a, b = shift(tempo)
  local ev = Jobs.pendingEvent
  if ev then
    ev.key = 'shift:' .. (Jobs.lastEventIdx or 0)
    local h = not H.off and H.on[ev.key]; local o = h and ev.opts[h[1]]
    if o then
      local err = V.err
      if o[2] then o[2]() end
      Jobs.pendingEvent = nil; V.err = err; say(ev.title .. ': ' .. V.lower(h[3]))
    end
  end
  return a, b
end
local resolve = V.Week.resolveShiftChoice
function V.Week.resolveShiftChoice(fn)
  local ev = Jobs.pendingEvent
  if ev and ev.key then for i, o in ipairs(ev.opts) do if o[2] == fn and fn then
    if H.did(ev.key, i, ev.title, o[1]:gsub(' %(.*$', '')) then say(ev.title .. L(': дальше решается само', ': settles itself from now on')) end
  end end end
  return resolve(fn)
end
-- what happens in the world
local spawn = V.Events.spawn
function V.Events.spawn(kind, cid)
  local ev = spawn(kind, cid)
  local h = not H.off and H.on['world:' .. kind]
  if h and V.Events.pending == ev and ev then
    local k = V.Events.KINDS[kind]; local o = k.o[h[1]]; local err = V.err
    if o and o[2] and o[2](V.person, { cid = ev.cid or ev.seen or W.S(V.hero) or 1, left = ev.left }) == false then o = k.o[#k.o]; if o[2] then o = nil end; h = { 0, '', o and T(o[1]) or '' } -- no money or strength: passed by
    elseif o then o = { o[1] } end
    if o and (not o[2] or o[2](V.person, { cid = ev.cid or ev.seen or W.S(V.hero) or 1, left = ev.left }) ~= false) then V.Events.pending = nil; say(T(k.t) .. ': ' .. V.lower(h[3])) end
    V.err = err
  end
  return ev
end
function H.world(kind, i)
  if not WORLD[kind] then return end
  local k = V.Events.KINDS[kind]
  if H.did('world:' .. kind, i, T(k.t), (T(k.o[i][1]):gsub(' %(.*$', ''))) then say(T(k.t) .. L(': дальше решается само', ': settles itself from now on')) end
end

-- friends ask for the same things
function H.friend(tpl, i, label)
  local s = L('Просьба друга', 'A friend asks') .. ': ' .. T(V.Social.ASKS[tpl])
  if H.did('friend:' .. tpl, i, s, (label:gsub(' %(.*$', ''):gsub(' %-%$.*$', ''))) then say(s .. L(': дальше решается само', ': settles itself from now on')) end
end
function H.settleFriend()
  local r = V.Social.pendingReq; local h = not H.off and r and H.on['friend:' .. r.tpl]
  if not h then return false end
  local name = r.name
  if not V.Social.settle(h[1]) then return false end
  V.screen = V.screen == 'friend_req' and 'place' or V.screen
  say(name .. ', ' .. T(V.Social.ASKS[r.tpl]) .. ': ' .. V.lower(h[3])); return true
end
-- the line for the weekly report
function H.line()
  local s = {}
  for _, x in ipairs(H.lines) do if now() - x[1] <= 8 then s[#s + 1] = x[2] end end
  H.lines = {}
  return s[1] and L('Как обычно. ', 'As usual. ') .. table.concat(s, '; ') .. '.' or nil
end
local function list() local out = {}; for k, h in pairs(H.on) do out[#out + 1] = { k, h } end; table.sort(out, function(a, b) return a[1] < b[1] end); return out end
local function draw()
  V.header(L('Привычки', 'Habits'))
  local y = V.wrap(L('Это решается само, одной строкой в итоге недели. Нажмите строку, чтобы вас снова спрашивали.', 'These settle themselves, in one line of the weekly report. Tap a line to be asked again.'), 74, 444, 22, 3) + 8
  local all = list()
  if not all[1] then V.wrap(L('Пока пусто. Ответьте на знакомую страницу одинаково три раза, и она перестанет занимать экран.', 'Nothing yet. Answer a familiar page the same way three times and it will stop taking the screen.'), y, 444, 24) end
  local a, b = V.pager(528, #all, 6)
  for i = a, b do
    local k, h = all[i][1], all[i][2]
    V.btn(8, y, 464, 56, '', function() App.tx(function() H.on[k] = nil; H.no[k] = 1; return true end) end)
    V.bold(18, y + 6, h[2], 440, 18); V.text(18, y + 29, h[3], 440, 17); y = y + 61
  end
  V.btn(8, 600, 464, 54, H.off and L('Привычки выключены: спрашивать обо всём', 'Habits are off: ask about everything') or L('Привычки включены', 'Habits are on'), function() App.tx(function() H.off = not H.off or nil; return true end) end)
  V.bottom(V.go('deals'))
end
App.reg('habit', {
  reset = function() H.on, H.seen, H.no, H.lines, H.busy, H.off = {}, {}, {}, {}, nil, nil end,
  extra = function() return { o = H.on, s = H.seen, n = H.no, x = H.off and 1 or nil } end,
  setExtra = function(x) H.on, H.seen, H.no, H.lines = x.o or {}, x.s or {}, x.n or {}, {}; H.off = x.x == 1 or nil end,
  deal_cards = function(cards) local n = #list(); if n > 0 or H.off then cards[#cards + 1] = { H.off and L('Привычки выключены', 'Habits are off') or L('Привычки: решается само · ', 'Habits: settled for you · ') .. n, V.go('habits') } end end,
  screens = { habits = draw },
})
