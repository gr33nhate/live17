from lupa.lua55 import LuaRuntime
lua=LuaRuntime()
lua.execute(open('Life17/index.lua').read()+"""
function verify(y,k)
 V.base=y V.year=y V.date(7) V.day=1 V.elapsed=0 V.pickMode(1)
 seed=k resize(1) modern=true civic=true legacy=false ocean=true profile=1 nations=3 density=5 chance=12
 gen()
 for _,e in ipairs(events) do assert(e.year<=y) end
 local air,nuc,planes=0,0,0
 for _,t in ipairs(Cities) do
 if t.air then assert(y>=1910) air=air+1 end
 if V.nuclear(t) then assert(y>=1960) nuc=nuc+1 end
 assert(t.income>=0 and t.spend>=0)
 assert(t.now==#t.items)
 for u,j in ipairs(t.items) do
 local yr=built(t,u)
 assert(V.tech(j)<=yr and yr<=y,j..' '..yr)
 if j==32 then planes=planes+1 end end
 for k=1,23 do local g=t.services[k] or t.business[k]
 if g then for u=1,g.count do
 local yr=V.yearBuilt(t,k,u)
 assert(yr<=y,k..' '..yr..' '..y)
 end end end end
 local db={}
 ctx={storage={read=function(_,f)return db[f]end,write=function(_,f,x)db[f]=x end}}
 local pop=V.world.pop
 save() seq=0 V.base=2026 load()
 assert(V.base==y and V.year==y and V.world.pop==pop)
 V.advance(210) pop=V.world.pop save() seq=0 V.base=2026 load()
 assert(V.base==y and V.year==y+1 and V.world.pop==pop)
 return air,nuc,planes
end""")
for year in (1850,1884,1885,1889,1890,1900,1909,1910,1959,1960,2005):
 a=[lua.globals().verify(year,i) for i in (1,2,3,4,5,123)]
 print(year,[sum(t) for t in zip(*a)],flush=True)
