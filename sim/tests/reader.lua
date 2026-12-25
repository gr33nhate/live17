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
  local tabs,commands,points={},0,0
  for i,op in ipairs(g:ops()) do
    if i>100 then break end
    local k=op[1]=='G' and 4 or op[1]=='P' and 2
    if k and op[k+1]>=712 and op[k+1]<774 then
      tabs[op[k]//96+1]=true
      commands=commands+1
      points=points+(#op-k+1)//2
    end
  end
  for i=1,5 do assert(tabs[i],'missing early dock picture '..i) end
  assert(commands<=50 and points<700,'dock drawing cost')
  -- the bars and the dock labels come before the map, so the reader's limit cuts the land, not the menu
  local bar,label
  for i,op in ipairs(g:ops()) do
    if i>200 then break end
    if op[1]=='T' and op[3]==7 then bar=true end
    if op[1]=='T' and op[3]>=760 then label=true end
  end
  assert(bar and label,'menu drawn after the map')
end
-- First the map as lines, as a reader without pictures (the web version) draws it; the picture comes after
local IMAGE,LAYERS=c.image,c.layers
c.image,c.layers=nil,nil
S.U.home('map')
local M=S.Map
-- Also inspect the *emitted* lines. Woodcuts and grass are expanded during painting.
local function checkArt()
  local towns,tufts,strokes=0,0,0
  local probe={}
  function probe:polyline(t)
    strokes=strokes+1
    assert(#t>=4 and #t<=120 and #t%2==0)
    for j=2,#t,2 do assert(t[j]>=82 and t[j]<=575,'painted outside map') end
    if #t==10 then
      assert(not (t[3]==t[5] and t[3]==t[7] and t[4]==t[8] and math.abs(t[6]-t[4])==4
        and math.abs(t[1]-t[3])==3 and math.abs(t[9]-t[3])==3 and t[2]==t[10]),'hex grid returned')
    end
  end
  function probe:rect(x,y,w,h) assert(y>=82 and y+h<=576) end
  function probe:text() end
  function probe:circle() end
  function probe:polygon() end
  M.draw(probe)
  for _,r in ipairs(M.rec) do
    if type(r)=='number' then tufts=tufts+1
    elseif type(r)=='table' and r[5]==5 and #r[3][3]>500 then towns=towns+1 end
  end
  assert(towns>0 and strokes>tufts,'missing engraved settlements')
  return tufts
end
local function checkMap()
  S.U.prepare()
  for j=1,30 do if c.turn()==0 then break end end
  draw(c,g)
  assert(not S.err and g:issued()<=1024,S.err or g:issued())
  checkDock()
  for _,op in ipairs(g:ops()) do
    if op[1]=='P' then assert(#op<=121,'more than 60 points per polyline') end
    if op[1]=='G' then assert(#op<=123,'more than 60 points per polygon') end
  end
  for _,r in ipairs(M.rec) do
    if type(r)=='number' then
      assert(r%1024>=87 and r%1024<=573,'grass outside viewport')
    elseif type(r)=='string' then
      local pts=S.Iso.unpack(r)
      for j=2,#pts,2 do assert(pts[j]>=82 and pts[j]<=575,'map stroke outside viewport') end
    else
      assert(r[2]>=82 and r[2]+r[4]-1<=575,'map rectangle or label outside viewport')
    end
  end
end
local function checkViews()
  local total,grass=0,0
  for i=1,6 do
    M.center=S.st.towns[i].cells[1]
    checkMap()
    grass=grass+checkArt()
    total=total+g:issued()
    for _,cell in ipairs(M.cells) do assert(M.hexAt(cell[1],cell[2])==cell[3]) end
  end
  assert(grass>0,"missing grass")
  M.big=true
  checkMap()
  M.big=false
  return total
end
for i=1,4 do if not M.on[i] then M.toggle(i) end end
checkViews()
-- Towns keep their woodcuts when the map is made lighter, and a tap on a hex never changes how a town is drawn
local function signs()
  local plain,all=0,0
  for _,r in ipairs(M.rec) do if type(r)=='table' and r[5]==5 then all=all+1; if #r[3][3]<60 then plain=plain+1 end end end
  return plain,all
end
for _,b in ipairs{560,315,200} do
  for i=1,6 do
    M.budget(b); M.sel=nil; M.center=S.st.towns[i].cells[1]
    checkMap()
    local plain,all=signs()
    assert(all>0 and plain==0,'plain town signs at budget '..b)
    for _,cell in ipairs(M.cells) do
      if S.W.owner(cell[3]) and cell[3]~=M.center then M.sel=cell[3]; checkMap(); assert(signs()==plain,'a tap changed the towns'); break end
    end
  end
end
M.budget(560); M.sel=nil
-- The town card and action button each use one native rounded outline.
M.sel=S.st.towns[S.st.hero.town==1 and 2 or 1].cells[1]
checkMap()
local frames=0
for _,op in ipairs(g:ops()) do
  if op[1]=='R' and op[3]>=582 and op[3]<700 and op[6]==0 then
    assert((op[2]==8 or op[2]==316) and op[8]>0 and op[9]==2,'card outline')
    frames=frames+1
  end
end
assert(frames==2,'missing or duplicate card/button frame')
M.sel=nil
-- A failed build retries immediately, preserving the layer selection.
local ready=M.ready
M.forget()
local tries=0
M.ready=function()
  tries=tries+1
  if tries==1 then error('not enough memory',0) end
  ready()
end
checkMap()
M.ready=ready
assert(tries==2 and not S.st.mapView)
local polyline,redraw=g.polyline,c.invalidate
local retry=false
c.invalidate=function() retry=true end
g.polyline=function(self,p)
  if self:issued()>110 then return nil,'limit_exceeded' end
  polyline(self,p)
end
draw(c,g)
-- a refused line ends the land for this frame: no error, the picture is kept, one new frame with a lighter map
assert(not S.err and retry and not S.st.mapView and M.rec and M.limits==1,'map limit handling')
local first=#M.rec
-- the reader keeps refusing: each frame makes the map lighter, never an error, and it ends
for n=1,12 do retry=false; draw(c,g); assert(not S.err,S.err); if not retry then break end end
assert(not retry and #M.rec<first,'map did not get lighter')
-- the bars, the dock and the card stay on the screen when the land is cut
local bar,card=false,false
for _,op in ipairs(g:ops()) do
  if op[1]=='T' and op[3]==7 then bar=true end
  if op[1]=='R' and op[2]==0 and op[3]==577 then card=true end
end
assert(bar and card,'menu or card lost when the map was cut')
g.polyline,c.invalidate=polyline,redraw
checkMap()
M.ready=function() error('broken map',0) end
local ok,msg=pcall(M.draw,g)
assert(not ok and msg=='broken map' and not S.st.mapView)
M.ready=ready
-- 0.35.0/1 saved bit 16 for the retired map style. Keep only the layer filters.
local layers=S.U.screens.layers()
assert(#layers==6)
for i=1,4 do layers[2+i][3]() end
assert(S.st.mapView==15)
S.st.mapView=31
assert(S.save())
for i=1,4 do M.toggle(i) end
assert(not S.st.mapView and S.load() and S.st.mapView==15)
for _,big in ipairs{false,true} do
  M.big=big
  checkMap()
  for i=1,4 do assert(not M.on[i]) end
  for _,r in ipairs(M.rec) do
    if type(r)=='table' then assert(r[5]~=2,'a name with the names layer off') end
  end
end
M.big=false
for i=1,4 do M.toggle(i) end
if os.getenv('SIM_MAP_SWEEP')=='1' then
  local count=S.W.w*S.W.h
  local total,peak=0,0
  for i=1,count do
    M.center=i
    M.sel=math.max(0,(i-1)//S.W.w-3)*S.W.w+(i-1)%S.W.w+1
    checkMap()
    total=total+g:issued()
    peak=math.max(peak,g:issued())
  end
  print(count,'frames, commands avg/max',total//count,peak)
  M.sel=nil
end
print('map views, limits, recovery and saved filters OK')
-- The map as one picture, the way of 0.36, kept for a reader that gives no layers (the layers: sim/tests/pan.lua): one g:image, the names and the hero's mark on top
c.image=IMAGE
S.Raster.broken=nil
M.forget(); M.budget(560); M.sel=nil
-- the picture is made in steps between frames (U.heavy.map); no call of the reader may work for more than 1.5 million
-- steps, on_draw included, whatever extend asked for: 0.36.0 made it all in one on_draw and the reader closed it
local most=0
local function timed(fn,...) local n=0; debug.sethook(function() n=n+1000 end,'',1000); local r=table.pack(pcall(fn,...)); debug.sethook(); if n>most then most=n end; assert(n<=1500000,'one call worked '..n); assert(r[1],r[2]) end
local function shown()
  for _=1,40 do
    timed(draw,c,g)
    local list=c.turn()
    if list==0 then return end
  end
  error('the map never got ready')
end
local function picture()
  local n,img=0,nil
  for _,op in ipairs(g:ops()) do if op[1]=='I' then n=n+1; img=op end end
  return n,img
end
for i=1,6 do
  M.sel=nil; M.center=S.st.towns[i].cells[1]
  S.U.prepare(); for j=1,30 do if c.turn()==0 then break end end
  local before=c.decoded or 0
  shown()
  local n,img=picture()
  assert(not S.err and n==1 and img[2]==0 and img[3]==82 and img[4]==480 and img[5]==494,S.err or 'no map picture')
  assert(g:issued()<300,'picture frame commands '..g:issued())
  checkDock()
  for _,r in ipairs(M.rec) do assert(type(r)=='table' and (r[5]==2 or r[5]==4),'only names and the mark over the picture') end
  -- ink in the picture: a map, not an empty page (bit 1 is black)
  local bmp,ink=img[6].bmp,0
  for k=63,#bmp do local b=bmp:byte(k); while b>0 do ink=ink+(b&1); b=b>>1 end end
  assert(ink>3000,'picture nearly empty '..ink)
  -- a tap on a hex outlines it on top: the picture is not made again
  for _,cell in ipairs(M.cells) do
    if cell[3]~=M.center and cell[1]>100 and cell[1]<380 and cell[2]>160 and cell[2]<500 then M.sel=cell[3]; break end
  end
  local made=c.decoded or 0
  timed(draw,c,g)
  assert(c.turn()==0 and (c.decoded or 0)==made,'a tap made the picture again')
  local cx,cy
  for _,cell in ipairs(M.cells) do if cell[3]==M.sel then cx,cy=cell[1],cell[2] end end
  local rings=0
  for _,op in ipairs(g:ops()) do
    if op[1]=='P' and #op==15 and op[2]==op[14] and op[3]==op[15] then
      local sx,sy=0,0
      for k=2,13,2 do sx=sx+op[k]; sy=sy+op[k+1] end
      if math.abs(sx/6-cx)<=2 and math.abs(sy/6-cy)<=2 then rings=rings+1 end
    end
  end
  assert(rings==3,'no outline of the chosen hex')
end
M.sel=nil
-- A swipe: the very next frame shows the map in its new place, with no word and no wait; the new picture comes by
-- itself, and the taps are answered meanwhile. Many swipes in a row never run out of the reader's eight pictures
do
  local story,scene=S.Story.tick,S.Scene.tick
  S.Story.tick,S.Scene.tick=function() end,function() end -- no page of the story over the map here
  M.center=S.W.idx(S.W.w//2,S.W.h//2); shown()
  local function drag(x0,y0,x1,y1)
    host.on_input(c,{type='pointer',phase='down',x=x0,y=y0}); timed(host.on_input,c,{type='pointer',phase='up',x=x1,y=y1})
  end
  local moves={{300,300,140,300},{140,300,300,300},{240,250,240,420},{240,420,240,250},{300,300,220,370}}
  for n=1,30 do
    local v,was=moves[n%#moves+1],M.center
    drag(table.unpack(v))
    assert(M.center~=was,'the swipe did not move the map')
    timed(draw,c,g)
    assert(not S.err and not S.U.busy,S.err or 'a swipe shows the word again')
    local k,img=picture()
    assert(k==1 and (M.view[2]==M.center or img[4]<480 or img[5]<494),'the map did not move at once')
    checkDock()
    -- a hex under the finger is the hex of the new place
    local hit=M.hexAt(M.spot(M.center,false,M.center))
    assert(hit==M.center,'a tap on the moved map finds a wrong hex')
    if n%3>0 then timed(c.turn) end -- the next swipe comes in the middle of the work
    if n%3==0 then shown(); k,img=picture(); assert(k==1 and img[4]==480 and img[5]==494 and M.next()==nil,'the new picture did not come') end
  end
  shown()
  assert(c.alive<=2 and not S.Raster.broken,'pictures are not given back: '..c.alive)
  -- to the town and back: the picture was kept
  local made=c.decoded; S.U.home('place'); shown(); made=c.decoded; S.U.home('map'); timed(draw,c,g)
  assert(not S.U.busy and c.decoded==made and picture()==1,'the way back to the map waits')
  -- a reader older than API 2.13 cannot show a part: the old place stays until the new picture is ready
  c.api.minor=12; drag(300,300,140,300); timed(draw,c,g); assert(not S.err and not S.U.busy and picture()==1); shown(); c.api.minor=42
  S.Story.tick,S.Scene.tick=story,scene
end
-- the whole world is a picture too
M.big=true; shown(); assert(not S.err and picture()==1,'overview picture'); M.big=false
-- the film of a journey moves every half second: lines, no picture
M.quick=true; M.forget(); shown(); assert(not S.err and picture()==0,'film as a picture'); M.quick=false
-- a reader that gives no picture: the map falls back to lines for good, without an error
local decode=c.image.decode
c.image.decode=function() return nil,'no' end
M.forget(); shown()
assert(not S.err and picture()==0 and S.Raster.broken and g:issued()>300,'fallback to lines')
c.image.decode=decode; S.Raster.broken=nil; M.forget()
shown(); assert(picture()==1)
assert(most>0 and most<=1500000)
print('map as one picture: views, taps, overview, film, fallback OK; longest call',most)
c.layers=LAYERS
-- Back: only the answer to "up" counts; a screen above another goes back, the outermost one lets the reader close the game
local function back() host.on_input(c,{type='key',key='back',phase='down'}); return host.on_input(c,{type='key',key='back',phase='up'}) end
local tick,scene=S.Story.tick,S.Scene.tick; S.Story.tick,S.Scene.tick=function() end,function() end -- no event in between
S.U.home('hero'); S.U.go('menu'); assert(back()==true and #S.U.stack==1 and S.U.stack[1][1]=='hero','Back does not go back one screen')
assert(back()==false and S.U.stack[1][1]=='hero','the outermost screen keeps Back to itself: the game cannot be left')
S.U.home('map'); S.Map.big=true; assert(back()==true and not S.Map.big and back()==false,'Back on the map of the world')
S.Story.tick,S.Scene.tick=tick,scene; S.Map.big=false
M.forget(); S.U.home('map'); timed(draw,c,g); for _=1,60 do if c.turn()==0 then break end end; timed(draw,c,g)
assert(not S.err and picture()>=1 and g:issued()<300,S.err or 'no map on layers')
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
