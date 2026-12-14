from lupa.lua54 import LuaRuntime
src=open('Life17/index.lua').read()
lua=LuaRuntime()
lua.execute(src+"""
function check(n,p,z)
 resize(z or 1)
 seed=n profile=p gen()
 local q={hero} local seen={[hero]=true} local h=1
 while h<=#q do local a=q[h] h=h+1
 for d=1,6 do local j=near(a,d) if j and road(a,j) and not seen[j] then seen[j]=true q[#q+1]=j end end end
 local count=0
 for i=1,total do
 if S[i] then assert(seen[i] and Routes[i],n..' unreachable '..i) end
 if W[i] then count=count+1 end
 if W[i] then season=2 assert(not ice(i)) season=4 if W[i]==0 then assert(not ice(i)) elseif p==3 then assert(ice(i)) elseif p==4 then assert(not ice(i)) end end
 for d=1,6 do local j=near(i,d) if j then assert(near(j,(d+2)%6+1)==i)
 assert(crossing(i,j)==crossing(j,i)) end end end
 for k,t in ipairs(Cities) do local pop=0 for _,i in ipairs(t.cells) do pop=pop+P[i] assert(S[i]==k) end assert(pop==t.pop and #t.cells<=6) end
 return count,#Cities,hero
end
""")
if __name__=='__main__':
 for n in range(1,101):
  for z in range(1,5): x=lua.globals().check(n,n%4+1,z)
  if n%10==0: print(n,x)
