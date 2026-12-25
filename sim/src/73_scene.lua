-- "Something has happened": a page with a title, a text, sometimes a face, and a few choices; then what came of it.
-- Scenes wait in a queue kept in the save, so a scene is known by its name and a plain table of what it is about:
--   Scene.def('fire', { t = pair or fn(a), x = pair or fn(a), who = fn(a) -> person or nil,
--     o = { { pair or fn(a), fn(a) -> text of the outcome or nil, can = fn(a) -> reason why not } } })
--   Scene.push('fire', { town = 3 })
local S = Sim
local L, U = S.L, S.U
local scr = U.screens
local Scene = { defs = {} }
S.Scene = Scene
function Scene.def(id, d) if Scene.defs[id] then error('duplicate id '..id) end Scene.defs[id] = d end
local function val(v, a) if type(v) == 'function' then return v(a) end return S.T(v) end
function Scene.push(id, a)
  local st = S.st
  if not Scene.defs[id] or not st or not st.hero or st.hero.dead then return false end
  if id=='incident' and S.Plan.running and a and a.id and (a.id<=60 or a.id>=221 and a.id<=240)
    and not S.Incidents.deck:get(a.id)[5] then
    local r=S.Plan.running
    r.minor=(r.minor or 0)+1
    return true
  end
  st.scenes = st.scenes or {}
  if #st.scenes >= 6 then return false end
  st.scenes[#st.scenes + 1] = { id = id, a = a or {} }
  return true
end
function Scene.waiting() local q = S.st and S.st.scenes; return q and #q or 0 end
-- the first scene of the queue is put before the player
function Scene.tick()
  if Scene.onward then Scene.onward() end   -- a week cut short by a page goes on (83_work)
  local st = S.st
  local q = st and st.scenes
  if not q or not q[1] or not st.hero or st.hero.dead then return end
  while q[1] and not Scene.defs[q[1].id] do table.remove(q, 1) end   -- a scene this version no longer has
  local top = U.stack[#U.stack]
  if q[1] and top and not U.bare[top[1]] and top[1] ~= 'scene' and top[1] ~= 'story' then U.go('scene') end
end
local function done()
  table.remove(S.st.scenes, 1)
  S.save()
  U.back()
end
scr.scene = function()
  local q = S.st.scenes
  local e = q and q[1]
  local d = e and Scene.defs[e.id]
  if not d then return { { 'h', L('Ничего не случилось', 'Nothing has happened') }, { 'b', L('Дальше', 'Go on'), function() U.back() end } } end
  local a = e.a
  local b = { { 'h', val(d.t, a) } }
  local who = d.who and d.who(a)
  if who and S.Face then b[#b + 1] = { 'img', 96, function(g, x, y) S.Face.who(g, x, y, 0.8, who); U.bold(x + 96, y + 30, S.People.name(who), 20) end } end
  if e.out then
    -- the outcome was written in the language of that moment: after a switch only the way on is left
    if e.ol == (S.ru and 1 or 0) then b[#b + 1] = { 't', e.out } end
    b[#b + 1] = { 'gap', 10 }
    local left = Scene.left and Scene.left() or 0
    if left > 0 then b[#b + 1] = { 'b', L('Остановиться сегодня', 'Stop here today'), function() Scene.halt(); done() end, L('осталось дней: ', 'days left: ') .. left } end
    b[#b + 1] = { 'b', L('Дальше', 'Go on'), done }
    return b
  end
  b[#b + 1] = { 't', val(d.x, a) }
  b[#b + 1] = { 'gap', 10 }
  for _, o in ipairs(d.o or { { {'Дальше', 'Go on'} } }) do
    local no = o.can and o.can(a)
    local label = val(o[1], a)
    b[#b + 1] = { 'b', label, function()
      if e.out or q[1] ~= e or (o.can and o.can(a)) then return end
      local out = o[2] and o[2](a)
      if S.st.hero.dead then S.forget(); U.home('dead'); return end
      if out == false then return end
      if S.Self then S.Self.deed(o.mark) end
      if type(out) == 'string' and out ~= '' then e.out, e.ol = out, S.ru and 1 or 0 else done() end
    end, nil, no }
  end
  return b
end
