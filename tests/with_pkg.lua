-- Old tests build their own fake reader without the data section. Run them on the package with
--   LUA_INIT_5_4=@tests/with_pkg.lua lua5.4 tests/<test>.lua     (tests/all.sh does it)
-- and every ctx they make gets the data section of Life17/ (tests/pkg.lua), as the reader has it.
local pkg = dofile('tests/pkg.lua')('Life17')
local raw = rawset
setmetatable(_G, { __newindex = function(t, k, v)
  if k == 'ctx' and type(v) == 'table' and v.package == nil then v.package = pkg end
  raw(t, k, v)
end })
