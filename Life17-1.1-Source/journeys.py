from lupa.lua55 import LuaRuntime
lua=LuaRuntime()
lua.execute(open('Life17/index.lua').read()+"""
local seen={}
function checkJourney(k,y)
 ctx={storage={read=function(_,f)return db[f]end,write=function(_,f,x)db[f]=x end}}
 V.base=y V.year=y V.date(12) V.day=31 V.elapsed=0 V.start=y V.pickMode(1)
 seed=k resize(1) modern=true civic=true legacy=false ocean=true profile=1 nations=3 density=5 chance=12
 V.reroll() V.person=V.candidate V.person.name='Алёна Ли' V.logbook={}
 gen()
 local p=V.person
 assert(V.age(p)==p.age or V.age(p)==p.age+1)
 assert(p[1]+p[2]+p[3]==15 and not city(hero).ghost and p.start==hero)
 local function verify(dest,mode)
 local db1=#V.logbook
 local len=mode and 1 or V.days(V.total[dest])
 local points=mode and 0 or V.total[dest]
 local date=V.stamp(len)
 local original=hero
 V.journey(dest,mode)
 assert(V.stamp(0)==date and hero==dest)
 local n=0
 for ix=#V.logbook-len+1,#V.logbook do
 local r=V.dayData(ix) assert(r[3]==len and r[2]==ix-#V.logbook+len)
 local a=r[4]
 local total=0
 for i=6,#r do
 local z=r[i] local m=fl(z/1000)%10
 local b=fl(z/10000) local f=z%10
 seen[m]=(seen[m] or 0)+1
 local x,w=V.leg(a,b,m,f)
 assert(x and w)
 if m==7 then assert(rail[key(a,b)]) end
 if m==8 then
 local ok=false for j=1,6 do if near(a,j)==b then ok=true end end assert(ok) end
 if f~=2 then a=b end
 total=total+fl(z/10)%100
 end
 assert(a==r[5])
 assert(total<=V.daily and (ix==#V.logbook or total==V.daily))
 n=n+total end
 assert(n==points and V.dayData(#V.logbook)[5]==dest)
 db={} local old=V.pack() save() V.person=nil seq=0 load()
 assert(old==V.pack() and V.stamp(0)==date and hero==dest)
 end
 for m=1,3 do
 if m==2 then hero=Cities[Countries[1].cap].cells[1] end
 V.changeMode(m)
 local best,value=nil,0
 for i=1,total do if V.total[i] and V.total[i]>value then best=i value=V.total[i] end end
 if best then verify(best) end end
 verify(hero,9)
 local f
 for _,t in ipairs(Cities) do if t.air then if not f then f=t else hero=f.cells[1] verify(t.cells[1],8) break end end end
 for _,t in ipairs(Cities) do if t.station and not t.ghost then local l=stops(t.stop) if #l>0 then hero=t.stop verify(l[1],7) break end end end
 return seen
end""")
for k in range(1,10):
 modes=lua.globals().checkJourney(k,1850 if k%2==0 else 2005)
 print(k,dict(modes),flush=True)
assert len(dict(modes))==9
