-- Read by the probe through require(): does the firmware run a file again on a second require, and
-- does the memory of what it returned come back when the app drops it?
PROBE_RUNS = (PROBE_RUNS or 0) + 1
local t = {}
for i = 1, 3000 do t[i] = { i, i + 1 } end
return t
