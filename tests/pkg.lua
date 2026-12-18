-- The data section of the package as ctx.package gives it on the reader (measured in December 2026): read() for a
-- whole file, open_text() for a reader of lines with seek(). Usage: ctx.package = dofile('tests/pkg.lua')('Life17')
local open = io.open
return function(dir)
  local function file(n) local f = open(dir .. '/data/' .. n, 'rb'); if not f then return nil end; local d = f:read('a'); f:close(); return d end
  return { read = function(_, n) return file(n) end, exists = function(_, n) return file(n) ~= nil end, size = function(_, n) local d = file(n); return d and #d end,
    open_text = function(_, n)
      local d, at = file(n), 0
      if not d then return nil end
      return { seek = function(_, o) at = o end, tell = function() return at end, close = function() end,
        read_line = function() local e = d:find('\n', at + 1, true); if not e then return nil end; local s = d:sub(at + 1, e); at = e; return s end }
    end }
end
