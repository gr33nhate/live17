from lupa.lua55 import LuaRuntime
from pathlib import Path
import sys
src=Path(sys.argv[1] if len(sys.argv)>1 else "Life17/index.lua").read_text()
stub=Path('slicebench.py').read_text().split('l.execute("""')[1].split('"""+src')[0].replace('function hook() n=n+1000 end','function hook() n=n+1000 if n%10000==0 then peak=math.max(peak,collectgarbage("count")) end end')
bench="""
function run(z,k,cc,den)
 civic=true modern=true ocean=true legacy=false resize(z) nations=cc density=den seed=k profile=1 chance=6 ru=true V.date(7)
 local function work() gen() screen='map' prepare() return true end
 collectgarbage() local base=collectgarbage('count')
 peak=base n=0
 V.run(work,true)
 local ticks,largest,all=0,0,0
 while V.task do
 ticks=ticks+1 largest=max(largest,n) all=all+n n=0
 on_tick(ctx) assert(ticks<5000)
 end
 assert(not V.failure,V.failure)
 collectgarbage()
 return fl(base),fl(peak),fl(collectgarbage('count')),#Cities,ticks,max(largest,n),all+n
end"""
for args in [(1,1,2,2),(1,1,3,5),(2,1,3,5),(3,1,3,5),(4,1,3,5),(4,27,6,9)]:
 for cap in (0,1024):
  l=LuaRuntime(max_memory=cap*1024)
  if cap: l.set_max_memory(cap*1024,total=True)
  try:
   l.execute(stub+src+bench)
   print(args,cap,l.globals().run(*args),flush=True)
  except Exception as e:print(args,cap,type(e).__name__,str(e)[:60])
