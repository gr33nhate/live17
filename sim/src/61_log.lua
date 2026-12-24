-- The log for the developer: what went wrong and what the game did just before. It is kept on the card as
-- simlog.txt and shown in the menu (a photo of the screen will do when the file is hard to reach).
--   a line: day of the life, screen, memory in KB, what happened; an error comes with the place in the code
--   the file is written at once on an error, at every save, on leaving, near the end of memory and every 12 screens;
--   the previous session stays in the file: a session that ended without "leave" ended by a crash or by the reader
local S = Sim
local U, L = S.U, S.L
local Log = { lines = {}, peak = 0, at = '' }
S.Log = Log
local FILE, KEEP, OLD = 'simlog.txt', 60, 40
local prev, steps, warned, started = nil, 0, false, false

local function top() local t = U.stack[#U.stack]; return t and t[1] or '-' end
local function day() return S.st and S.st.day or 0 end
local function line(text)
  local l = Log.lines
  l[#l + 1] = 'd' .. day() .. ' ' .. top() .. ' ' .. S.memKB() .. 'KB ' .. text
  if #l > KEEP then table.remove(l, 1) end
end
-- the whole file: the session now, then the one before it
function Log.text()
  local h = S.st and S.st.hero
  local head = 'LifeSim ' .. S.ver .. ' bank ' .. tostring(S.bankMode) .. ' heap ' .. S.POOL .. 'KB mem ' .. S.memKB() .. 'KB peak ' .. Log.peak .. 'KB (' .. Log.at .. ')'
    .. (h and (' year ' .. S.year() .. ' age ' .. S.Hero.age() .. ' towns ' .. #S.st.towns .. ' people ' .. #h.pp) or '')
  return head .. '\n== this session\n' .. table.concat(Log.lines, '\n') .. (prev and ('\n== the session before\n' .. prev) or '') .. '\n'
end
function Log.keep()
  if not (started and ctx and ctx.storage) then return end
  pcall(function() ctx.storage:write(FILE, Log.text()) end)
end
-- an error: its message and the way the code came to it, written to the card at once
local lastE, same = nil, 0
function Log.err(where, e, trace)
  -- a screen that fails fails at every frame: the same error again is only counted
  if tostring(e) == lastE then same = same + 1; if same == 10 or same == 100 then line('  the same again x' .. same) end; return end
  lastE, same = tostring(e), 0
  line('ERROR ' .. where .. ': ' .. tostring(e))
  if trace then for t in tostring(trace):gmatch('[^\n]+') do if t:find('%.lua:%d') then line('  ' .. t:gsub('^%s+', ''):sub(1, 120)) end end end
  Log.keep()
end
function Log.note(text) line(text) end
-- the place in the code is read while the error is still there; xpcall gives it, where the reader has debug
local trace
local function grab(e) trace = debug and debug.traceback and debug.traceback(tostring(e), 2) or nil; return e end
function Log.call(where, fn, ...)
  trace = nil
  local ok, e
  if xpcall then ok, e = xpcall(fn, grab, ...) else ok, e = pcall(fn, ...) end
  if not ok then Log.err(where, e, trace) end
  return ok, e
end
-- every change of screen: a step of the trail, the peak of memory, the file now and then
local lean = U.lean
function U.lean(name)
  lean(name)
  local kb = S.memKB()
  if kb > Log.peak then Log.peak, Log.at = kb, name end
  line('> ' .. name)
  steps = steps + 1
  if kb >= U.TIGHT and not warned then warned = true; line('MEMORY near the end'); Log.keep()
  elseif kb < U.TIGHT - 200 then warned = false end
  if steps % 12 == 0 then Log.keep() end
end
-- a new session: the file of the last one is kept below this one, with how it ended
function Log.start()
  local ok, s = pcall(function() return ctx.storage:read(FILE) end)
  if ok and type(s) == 'string' then
    local now = s:match('== this session\n(.-)\n== the session before') or s:match('== this session\n(.*)$') or ''
    local list = {}
    for l in now:gmatch('[^\n]+') do list[#list + 1] = l end
    while #list > OLD do table.remove(list, 1) end
    local last = list[#list] or ''
    local head = s:match('^[^\n]*') or ''
    prev = head .. '\n' .. table.concat(list, '\n') .. (last:find('LEAVE', 1, true) and '' or '\nENDED WITHOUT LEAVE: a crash, the memory or the reader closed the game')
  end
  started = true
  line('START ' .. S.ver)
  Log.keep()
end
function Log.leave() line('LEAVE'); Log.keep() end
S.on('begin', function() line('NEW LIFE year ' .. S.year()) end)
S.on('load', function() line('LOADED') end)

U.screens.log = function()
  local b = { { 'h', L('Журнал ошибок', 'Error log') },
    { 't', L('Файл simlog.txt рядом с сохранениями. Если игра упала, пришлите его или снимок этого экрана.', 'The file simlog.txt lies next to the saves. If the game crashed, send it or a photo of this screen.') } }
  for l in Log.text():gmatch('[^\n]+') do b[#b + 1] = { 's', l } end
  return b
end
