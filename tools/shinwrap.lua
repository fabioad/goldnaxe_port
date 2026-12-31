-- shinwrap: stress_gate.lua with Shin Akuma: g_u2shin = SFC_SHIN bits (1 = side 0, 2 = side 1) written every frame
local L = dofile("/home/oldman/sfc/src/snesport/tests/lib.lua")
for line in io.lines(assert(os.getenv("SFC_SYM"))) do
  local v, n = line:match("^(%x+) (%S+)$")
  if v and #v == 8 and n == "g_u2shin" then SHINA = tonumber(v, 16) end
end
local sh = tonumber(os.getenv("SFC_SHIN") or "1")
emu.addEventCallback(function()
  emu.write(SHINA, sh & 1, emu.memType.snesWorkRam); emu.write(SHINA + 1, (sh >> 1) & 1, emu.memType.snesWorkRam)
end, emu.eventType.startFrame)
dofile("/home/oldman/sfc/src/snesport/tests/stress_gate.lua")
