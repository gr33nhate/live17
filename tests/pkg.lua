-- The data section of the package as ctx.package gives it on the reader (measured in December 2026): read() for a
-- whole file, open_text() for a reader of lines with seek(). Usage: ctx.package = dofile('tests/pkg.lua')('Life17')
local open = io.open
-- short: the longest line open_text reads when no max_line_bytes is given (512 by the docs; the old game's tests give none).
-- The lines come from the card: a file kept as a string would count as memory of the game
return function(dir, short)
  local function file(n) local f = open(dir .. '/data/' .. n, 'rb'); if not f then return nil end; local d = f:read('a'); f:close(); return d end
  return { read = function(_, n) return file(n) end, exists = function(_, n) return file(n) ~= nil end, size = function(_, n) local d = file(n); return d and #d end,
    open_text = function(_, n, opts)
      local f, most = open(dir .. '/data/' .. n, 'rb'), opts and opts.max_line_bytes or short
      if not f then return nil end
      return { seek = function(_, o) f:seek('set', o); return true end, tell = function() return f:seek() end, close = function() if f then f:close(); f = nil end end,
        read_line = function()
          local s = f:read('L')
          if s and most and #s > most + 1 then return nil, 'limit_exceeded' end
          return s
        end }
    end }
end
