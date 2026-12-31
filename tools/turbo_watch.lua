-- idle boot: print g_turbo / g_attractphase / g_menu every 500 fields (blank SRAM), stop at SFC_END
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local n = 0; local stop = tonumber(os.getenv('SFC_END') or '16000')
local function g(nm) return L.u16(L.addr(nm)) end
emu.addEventCallback(function()
  n = n + 1
  if n % 500 == 0 then print(string.format('W f=%d menu=%d attract=%d turbo=%d', n, g('g_menu'), g('g_attractphase'), g('g_turbo'))) end
  if n >= stop then emu.stop(0) end
end, emu.eventType.endFrame)
