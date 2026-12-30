-- Exercise a short line and a failed fallback read, then retry in the same session.
local pkg=assert(os.getenv('SIM_PKG'))
local fake,g=dofile('sim/tests/fake.lua')({seed=9,timers=true})
local p=fake.package
local read,open=p.read,p.open_text
local fail,misses,maxBytes=true,0,0
function p:read(name)
  local data=read(self,name)
  if name:find('%d+%.txt$') then
    if fail then fail=false; error('not enough memory',0) end
    maxBytes=math.max(maxBytes,#data)
    assert(#data<=128*1024,name)
  end
  return data
end
function p:open_text(name,opts)
  local f=open(self,name,opts)
  local line=f.read_line
  function f:read_line()
    local s=line(self)
    if fail or (s and #s>128) then misses=misses+1; return nil end
    return s
  end
  return f
end
dofile(pkg..'/index.lua')
on_load(fake)
local S=Sim
-- with no life begun the year is 1900: of the words of an age ('[1935:old|new]') the first one is shown
-- and a man stands for the hero where the language forks by the sex
local function shown(raw)
  if S.how[5] then raw=raw:gsub('<([^<>|]*)|[^<>|]*>','%1') end
  return (raw:gsub('\1','\n'):gsub('%[1%d%d%d:([^|%]]*)|[^%]]*%]','%1')) end
local ok,err=pcall(S.L,-1)
assert(not ok and tostring(err):find('not enough memory',1,true),tostring(err))
for _,lang in ipairs{'ru','en','zh','es','pl','vi','ru'} do
  S.setLang(lang)
  local i,block=0,0
  while true do
    local data=read(p,lang..block..'.txt')
    if not data then break end
    for raw in data:gmatch('([^\n]*)\n') do
      if i>0 then assert(S.L(-i)==shown(raw),lang..' record '..i) end
      i=i+1
    end
    block=block+1
  end
  assert(i>12000)
end
fail=true
ok,err=pcall(S.Map.pic,g,'map',48,743)
assert(not ok and tostring(err):find('not enough memory',1,true),tostring(err))
for _,name in ipairs{'map','place','hero','deals','journal'} do
  local n=g:issued()
  S.Map.pic(g,name,48,743)
  assert(g:issued()>n,name)
end
on_leave()
assert(misses>2 and maxBytes>0)
print('OK failed bank read, retry, long lines, dock, exit. Largest fallback in bytes',maxBytes)
