-- Check the compact index against the original lines, then exercise the overview
-- and the save writer. Optional arg[1] is an existing save, opened read-only.
local pkg=assert(os.getenv('SIM_PKG'))
local fake,canvas=dofile('sim/tests/fake.lua')({seed=9,timers=true})
dofile('sim/tests/strict.lua')
dofile(pkg..'/index.lua')
on_load(fake)
local S=Sim
-- with no life begun the year is 1900: of the words of an age ('[1935:old|new]') the first one is shown
-- and a man stands for the hero where the language forks by the sex
local function shown(raw)
  if S.how[5] then raw=raw:gsub('<([^<>|]*)|[^<>|]*>','%1') end
  return (raw:gsub('\1','\n'):gsub('%[1%d%d%d:([^|%]]*)|[^%]]*%]','%1')) end
local open=fake.package.open_text
for _,mode in ipairs{'line','whole'} do
  fake.package.open_text=mode=='line' and open or nil
  for _,name in ipairs{'ru','en','zh','es','pl','vi'} do
    S.setLang(name)
    local n=0
    local block=0
    while true do
      local text=fake.package:read(name..block..'.txt')
      if not text then break end
      assert(#text<=128*1024)
      for raw in text:gmatch('([^\n]*)\n') do
        if n>0 then assert(S.L(-n)==shown(raw),name..' line '..n) end
        n=n+1
      end
      block=block+1
    end
    assert(n>1 and S.bankMode==mode)
    print('OK index',mode,name,n-1)
  end
end
fake.package.open_text=open
S.setLang(true)
local M,W=S.Map,S.W
for size=1,3 do
  S.Create.reroll()
  S.Create.size=size
  S.begin(1910,3,S.Create.p,nil,'777',6)
  while fake.turn()>0 do end
  M.big=true
  canvas:clear()
  M.ready(); M.draw(canvas) -- a frame only shows the picture, the steps between frames make it
  assert(canvas.issued()<=1024)
  for i=1,W.w*W.h do
    local a,b=W.xy(i)
    local x=math.floor(10.501+(a+0.25+b%2*0.5)*(460/W.w))
    local y=math.floor(110.501+(b+0.5)*(452/W.h))
    assert(M.hexAt(x,y)==i,i)
  end
  assert(not M.hexAt(0,0))
  M.big=false
  canvas:clear()
  M.ready(); M.draw(canvas) -- a frame only shows the picture, the steps between frames make it
  local seen=0
  for i=1,W.w*W.h do
    local x,y=M.spot(i,false,M.center)
    if x>=0 and x<480 and y>=82 and y<576 then seen=seen+1; assert(M.hexAt(x,y)==i,i) end
  end
  assert(seen>20,'few hexes on the map')
  M.forget()
  assert(not M.hexAt(200,300))
end
print('OK map hit tests, three sizes')
local state=S.st
if arg[1] then
  local f=assert(io.open(arg[1],'rb'))
  local raw=f:read('a')
  f:close()
  -- No migration here. Compare the writer on exactly the same input across builds.
  state=S.parse(assert(raw:match('^S%d(.*})')))
else
  state.exercise={}
  for i=1,600 do state.exercise[i]={i,-i,i%2==1,'line\n"with"\\escapes',x=i,[22]=false} end
end
local high=0
local function sample() high=math.max(high,collectgarbage('count')) end
collectgarbage('collect')
local before=collectgarbage('count')
debug.sethook(sample,'',2000)
local body=S.dump(state)
sample()
debug.sethook()
assert(S.dump(S.parse(body))==body)
if arg[1] then
  local f=assert(io.open(arg[1],'rb'))
  assert(body==f:read('a'):match('^S%d(.*})'))
  f:close()
end
print('OK save round trip, bytes',#body,'sampled extra KiB',math.floor(high-before))
