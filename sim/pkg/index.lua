local N=7
local NAMES={'on_load','on_draw','on_input','on_tick','on_resume','on_leave'}
local dir
if rawget(_G,'package')and dofile then
local d=debug and debug.getinfo and debug.getinfo(1,'S')local s=d and d.source
dir=type(s)=='string'and s:sub(1,1)=='@'and(s:sub(2):match('^(.*/)')or'')or''
end
local function read(i)
if i==0 then i=N+1 end
if dir then return pcall(dofile,dir..'c'..i..'.lua')end
return pcall(require,'c'..i)
end
local function run(c)
for i=1,N do
local t=dir and dofile(dir..'c'..i..'.lua')or require('c'..i)
local f=t[1]t[1]=nil
f(read)f,t=nil,nil
if c and c.gc then pcall(c.gc.collect,c.gc)elseif rawget(_G,'collectgarbage')then collectgarbage()end
end
end
if rawget(_G,'collectgarbage')then run()return end
local game,pass={},{}
for _,n in ipairs(NAMES)do pass[n]=function(...)local g=game[n]if g then return g(...)end end end
function pass.on_load(c,...)
if not game.on_load then
run(c)
for _,n in ipairs(NAMES)do game[n]=rawget(_G,n)_G[n]=pass[n]end
end
return game.on_load(c,...)
end
for _,n in ipairs(NAMES)do _G[n]=pass[n]end
