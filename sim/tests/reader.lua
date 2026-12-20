-- Exercise the reader entry path: no package, dofile or collectgarbage, callbacks captured before on_load.
local pkg=os.getenv('SIM_PKG') or 'sim/pkg'
local c,g=dofile('sim/tests/fake.lua')({seed=9,timers=true})
-- Stream the banks from files. Buffering a whole language in the fixture inflates the startup peak.
function c.package:open_text(name)
  local f=assert(io.open(pkg..'/data/'..name,'rb'))
  return {seek=function(_,n) return f:seek('set',n) end, tell=function() return f:seek() end,
    read_line=function() return f:read('L') end, close=function() f:close() end}
end
-- An optional old session is copied into the fake card. Writes never reach the originals.
local session=os.getenv('SIM_SAVES')
if session then
  for _,name in ipairs{'sim.txt','simb.txt','simhead.txt','simlang.txt','simlog.txt','simkeep.txt','simkeep.txtb'} do
    local f=io.open(session..'/'..name,'rb')
    if f then c.files[name]=f:read('a'); f:close() end
  end
  assert(c.files['sim.txt'] or c.files['simb.txt'],'missing save')
end
local host={_G=false}
host._G=host
local hidden={package=true,dofile=true,debug=true,collectgarbage=true,load=true,loadfile=true}
setmetatable(host,{__index=function(_,k) if not hidden[k] then return _G[k] end end})
local loaded,parts,peak={},0,0
local function sample() peak=math.max(peak,collectgarbage('count')) end
function host.require(name)
  assert(name:match('^c%d+$'),name)
  if not loaded[name] then
    parts=parts+1
    local part=assert(loadfile(pkg..'/'..name..'.lua','t',host))
    sample()
    loaded[name]=part()
  end
  return loaded[name]
end
collectgarbage('collect')
local base=collectgarbage('count')
assert(loadfile(pkg..'/index.lua','t',host))()
local boot,draw,leave=host.on_load,host.on_draw,host.on_leave
assert(not host.Sim and parts==0)
local collect=c.gc.collect
c.gc.collect=function() sample();collect() end
boot(c)
sample()
assert(parts>1)
local loader=math.floor(peak-base)
for _,part in pairs(loaded) do assert(part[1]==nil,'chunk retained') end
draw(c,g)
sample()
assert(not host.Sim.err and g:issued()>0 and host.Sim.bankMode=='line')
collectgarbage('collect')
print('reader callbacks OK',host.Sim.ver,parts,'parts, loader KiB',loader,'through first draw',math.floor(peak-base),'idle',math.floor(collectgarbage('count')-base))
local S=host.Sim
if session then
  assert(S.load() and S.st.hero,'old save did not load')
  S.U.home('hero')
  draw(c,g)
  assert(not S.err,S.err)
  print('previous save OK')
end
S.Create.reroll()
S.Create.size,S.Create.p.age=3,22
S.begin(1900,3,S.Create.p,nil,'3589',1)
for i=1,300 do if c.turn()==0 then break end end
assert(S.st.hero and not S.err)
for _,ru in ipairs{true,false,true} do
  S.setLang(ru)
  for _,screen in ipairs{'hero','place','wards','work','home','clinic'} do
    S.U.home(screen);S.U.prepare()
    for i=1,300 do if c.turn()==0 then break end end
    draw(c,g);assert(not S.err,S.err)
  end
end
assert(S.save() and S.load())
leave()
assert(c.files['simlog.txt']:find('LEAVE',1,true))
print('reader generation, RU/EN, saves, exit OK')
