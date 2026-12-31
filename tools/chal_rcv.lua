-- (USF2 e) FIGHTERS' challenger.lua (copied as challenger_v46.lua) + spc_rcv logged every 50 fields and at each menu change
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local n, lastm, lastr = 0, -1, -1
emu.addEventCallback(function()
  n = n + 1
  local m = L.u16(L.addr('g_menu')); local r = emu.read(L.addr('spc_rcv'), L.W)
  if m ~= lastm or r ~= lastr or n % 500 == 0 then print(string.format('RCV n=%d menu=%d spc_rcv=%d', n, m, r)); lastm = m; lastr = r end
end, emu.eventType.endFrame)
dofile('/home/oldman/sfc/build/continue-20261206-claude-usf2-front/tools/challenger_v46.lua')
