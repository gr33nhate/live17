-- compiled by luac of Lua 5.5 (32-bit numbers) and packed as bytecode
return function(a)
  local t = { 'bytecode works' }
  return t[1] .. ' ' .. (a + 22)
end
