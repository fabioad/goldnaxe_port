-- (USF2 d) debug pair fight (SFC_PAIR "a,b" fighter ids), screenshots at SFC_SHOTS frames, stop at the last one.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local a, b = (os.getenv('SFC_PAIR') or '0,4'):match('(%d+),(%d+)')
local shots, last = {}, 0
for e in (os.getenv('SFC_SHOTS') or '600'):gmatch('[^,]+') do shots[tonumber(e)] = true; last = math.max(last, tonumber(e)) end
local n = 0
emu.addEventCallback(function()
  n = n + 1
  if n == 30 then L.setd('pair', (tonumber(a) + 1) | ((tonumber(b) + 1) << 8)) end
  if shots[n] then L.shot(string.format('p%s_%s_%05d', a, b, n)) end
  if n >= last then emu.stop(0) end
end, emu.eventType.endFrame)
