-- (USF2 SNDE) the COMMON-hole restore: debug pair 17,4 (variant: the package overwrites the COMMON holes), then
-- 0,4 (stock, no front end between: the restore package), then 6,3 (stock again: nothing). Logs U2 uploads + flag.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local syms = {}
for line in io.lines(assert(os.getenv('SFC_SYM'))) do
  local bk, ad, k = line:match('^(%x%x):(%x%x%x%x) (%S+)$')
  if k then syms[k] = tonumber(bk .. ad, 16) end
end
local n = 0
local function log(s) print(string.format('n=%d %s flag=%d', n, s, emu.read(0x197E, L.W))) end
local function hook(k, fn) local pc = syms[k]; emu.addMemoryCallback(fn, emu.callbackType.exec, pc, pc, emu.cpuType.snes, emu.memType.snesMemory) end
hook('SndMatchL', function() log('SndMatchL') end)
hook('U2SndCommonL', function() log(string.format('U2SndCommonL snd_stage=%04X', L.u16(L.addr('snd_stage')))) end)
hook('U2MsuUploadL', function() local s = emu.getState(); log(string.format('U2MsuUploadL off=%d', s['cpu.x'] * 65536 + s['cpu.a'])) end)
hook('snd_match_done', function() log('snd_match_done') end)
emu.addEventCallback(function()
  n = n + 1
  if n == 30 then L.setd('pair', 18 | (5 << 8)) end
  if n == 400 then L.setd('pair', 1 | (5 << 8)); L.w16(L.addr('g_dbgreset'), 1) end
  if n == 800 then L.setd('pair', 7 | (4 << 8)); L.w16(L.addr('g_dbgreset'), 1) end
  if n == 1200 then emu.stop(0) end
end, emu.eventType.endFrame)
