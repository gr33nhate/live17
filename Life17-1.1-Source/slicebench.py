from lupa.lua54 import LuaRuntime
from pathlib import Path
for version in ['../v14','.' ]:
 if not Path(version+'/Life17/index.lua').exists(): continue
 l=LuaRuntime()
 src=Path(version+'/Life17/index.lua').read_text()
 l.execute("""
 tick=0
 ctx={storage={read=function(_,k)return nil end,write=function()end},clock={millis=function() return 0 end},set_tick=function(_,x)tick=x end,invalidate=function()end}
 local old=coroutine.create
 function hook() n=n+1000 end
 coroutine.create=function(fn) local c=old(fn) debug.sethook(c,hook,'',1000) return c end
 ctx.layers={create=function() return {draw=function(_,fn)fn({rect=function()end,clear=function()end,text=function()end,line=function()end})end} end}
 ctx.fonts={small={measure=function()return 2 end}}
 """+src+"""
function time15(z,k,cc,den)
 civic=true modern=true ocean=true legacy=false resize(z) nations=cc density=den seed=k profile=1 chance=6 ru=true V.date(7)
 local function run()
 gen() screen='map' prepare() return true end
 local i,biggest,phase,all,ram=0,0,0,0,0
 n=0 collectgarbage()
 debug.sethook(hook,'',1000)
 if V.run then V.run(run,true) else run() end
 repeat
 i=i+1
 if n>biggest then biggest=n phase=V.task and V.task.phase or -1 end
 all=all+n ram=max(ram,collectgarbage('count')) n=0
 if not V.task then break end
 on_tick(ctx)
 until i>=10000
 debug.sethook()
 assert(not V.failure,V.failure)
 return i,biggest,phase,all,fl(ram),#Cities,hero
end""")
 for args in [(1,1,3,5),(2,123,3,5),(3,72,3,5),(4,1,3,5),(4,27,6,9),(1,23,6,9)]:
  print(version,args,l.globals().time15(*args),flush=True)
