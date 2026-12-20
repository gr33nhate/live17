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
-- Follow the actual random-fate buttons and redraw between every generation timer.
local function tap(x,y)
  host.on_input(c,{type='touch',x=x,y=y})
  draw(c,g)
  assert(not S.err,S.err)
end
S.U.home('start')
draw(c,g)
for _,r in ipairs(S.U.hits) do
  if r[1]>210 and r[2]>440 then tap(r[1]+12,r[2]+10);break end
end
assert(S.U.stack[#S.U.stack][1]=='origin')
tap(298,750)
assert(S.genTap)
for i=1,300 do
  local n=c.turn()
  draw(c,g)
  assert(not S.err,S.err)
  if n==0 then break end
end
assert(S.st.hero and not S.genTap and not S.saveError)
assert(S.st.sz==3 and #S.st.towns==24)
-- The dock must have all five pictures even if later vector commands are dropped.
local function checkDock()
  local tabs={}
  for i,op in ipairs(g:ops()) do
    if i>100 then break end
    if op[1]=='P' and op[3]>=712 and op[3]<774 then tabs[op[2]//96+1]=true end
  end
  for i=1,5 do assert(tabs[i],'missing early dock picture '..i) end
  -- the bars and the dock labels come before the map, so the reader's limit cuts the land, not the menu
  local bar,label
  for i,op in ipairs(g:ops()) do
    if i>200 then break end
    if op[1]=='T' and op[3]==7 then bar=true end
    if op[1]=='T' and op[3]>=760 then label=true end
  end
  assert(bar and label,'menu drawn after the map')
end
S.U.home('map')
for i=1,6 do
  S.Map.center=S.st.towns[i].cells[1]
  S.U.prepare()
  for j=1,30 do if c.turn()==0 then break end end
  draw(c,g)
  assert(not S.err and g:issued()<=1024,S.err or g:issued())
  checkDock()
end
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
