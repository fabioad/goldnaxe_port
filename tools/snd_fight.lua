-- (USF2 SNDE) a debug pair fight (SFC_PAIR "a,b"), scripted P1 inputs: heavy kick whiffs (R), Evil Ryu's Ashura
-- Senku (F, D, DF + three punches) or V.Ken's kicks, then P2 at 1 HP is hit -> round won -> the round-win voice.
-- Log (stdout): every sound-event call (SndOwnL / SndComL with A, X), every queued PLAYQ (SndQPlay: driver id), the
-- S-DSP key-ons with the voice's SRCN / pitch (the new samples use SRCN 47-51 / 59-63), U2SndExtraL / U2MsuUpload
-- with the frame (the upload's cost), the stream starts (SndReq). SFC_SNDLOG = optional file for the same lines.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local a, b = (os.getenv('SFC_PAIR') or '17,4'):match('(%d+),(%d+)')
local script = os.getenv('SFC_SCRIPT') or 'er'
local maxf = tonumber(os.getenv('SFC_MAXF') or '2400')
local syms = {}
for line in io.lines(assert(os.getenv('SFC_SYM'))) do
  local bk, ad, k = line:match('^(%x%x):(%x%x%x%x) (%S+)$')
  if k then syms[k] = tonumber(bk .. ad, 16) end
end
local logf = os.getenv('SFC_SNDLOG') and assert(io.open(os.getenv('SFC_SNDLOG'), 'w'))
local n, t = 0, nil
local function log(s)
  s = string.format('f=%d %s', n, s)
  print(s)
  if logf then logf:write(s .. '\n'); logf:flush() end
end
local function reg(r) return emu.getState()['cpu.' .. r] end
local function hook(k, fn)
  local pc = assert(syms[k], k)
  emu.addMemoryCallback(fn, emu.callbackType.exec, pc, pc, emu.cpuType.snes, emu.memType.snesMemory)
end
hook('SndOwnL', function() log(string.format('SndOwnL own=%d x=%04X', reg('a') & 0xFF, reg('x'))) end)
hook('SndComL', function() log(string.format('SndComL com=%d x=%04X p142=%d p143=%d', reg('a') & 0xFF, reg('x'),
  emu.read(0x1200 + L.addr('p_142'), L.W), emu.read(0x1200 + L.addr('p_143'), L.W))) end)
local loaded = 0
hook('snd_match_done', function() loaded = loaded + 1 end)
hook('SndQPlay', function() log(string.format('PLAYQ id=%d panvol=%04X', reg('a') & 0xFF, reg('y'))) end)
hook('SndReq', function() log(string.format('STREQ desc=%d id=%d', reg('a'), reg('x'))) end)
hook('U2SndExtraL', function() log('U2SndExtraL') end)
hook('U2MsuUploadL', function() log(string.format('U2MsuUpload off=%04X%04X', reg('x'), reg('a'))) end)
hook('SndMatchL', function() log('SndMatchL') end)
hook('snd_match_done', function() log('snd_match_done') end)
emu.addMemoryCallback(function(address, value)
  local r = emu.read(0xF2, emu.memType.spcMemory)
  if r ~= 0x4C then return end
  for v = 0, 7 do
    if value & (1 << v) ~= 0 then
      local d = function(x) return emu.read(v * 16 + x, emu.memType.spcDspRegisters) end
      log(string.format('KON v%d srcn=%d pitch=%04X vol=%d/%d', v, d(4), d(2) | (d(3) << 8), d(0), d(1)))
    end
  end
end, emu.callbackType.write, 0xF3, 0xF3, emu.cpuType.spc, emu.memType.spcMemory)

-- inputs per tick of the script (SNES pad words: right $0100 left $0200 down $0400 up $0800, Y $4000 X $0040
-- L $0020 = punches, B $8000 A $0080 R $0010 = kicks)
local R, D, DR, P3 = 0x0100, 0x0400, 0x0500, 0x4060
local seq = {}
local function add(word, k) for _ = 1, k do seq[#seq + 1] = word end end
add(0, 20)
if script == 'specials' then
  add(D, 3); add(DR, 3); add(R, 2); add(R | 0x4000, 3); add(0, 80)       -- Hadoken (qcf + LP)
  add(R, 3); add(D, 3); add(DR, 2); add(DR | 0x4000, 3); add(0, 90)     -- Shoryuken (F, D, DF + LP)
  add(D, 3); add(0x0600, 3); add(0x0200, 2); add(0x0200 | 0x8000, 3); add(0, 90)  -- Tatsumaki (qcb + LK)
end
if script == 'buttons' then
  for _, w in ipairs({0x4000, 0x0040, 0x0020, 0x8000, 0x0080, 0x0010}) do add(w, 3); add(0, 50) end
end
add(0x0010, 3); add(0, 60)                      -- heavy kick whiff (R)
add(0x0010, 3); add(0, 60)
if script == 'er' then
  add(R, 3); add(D, 3); add(DR, 2); add(DR | P3, 6); add(0, 90)   -- Ashura Senku
  add(R, 3); add(D, 3); add(DR, 2); add(DR | P3, 6); add(0, 90)
end
add(0x4000, 3); add(0, 40)                      -- jabs into P2 (HP 1)
local pending_hit = #seq
add(0x8000, 3); add(0, 30)
add(0x4000, 3); add(0, 30)
local hp1 = false
emu.addEventCallback(function()
  n = n + 1
  if n == 30 then L.setd('pair', (tonumber(a) + 1) | ((tonumber(b) + 1) << 8)) end
  if n == 150 then
    L.w16(L.addr('g_nointro'), 1); L.w16(L.addr('g_dbgnoclamp'), 1)
    L.w16(L.addr('g_dbgx1'), 520); L.w16(L.addr('g_dbgx2'), 900); L.w16(L.addr('g_dbgcam'), 520)
    L.w16(L.addr('g_dbgreset'), 1); loaded = 0
  end
  if t == nil and n > 150 and loaded >= 1 then t = 0; log('START script') end
  if t == nil then L.setpads({}, {}); return end
  L.setpads({}, {})
  if t < pending_hit then
    L.w16(0x1300 + L.addr('p_x'), 900)            -- P2 far away: everything whiffs
  elseif not hp1 then
    hp1 = true
    local px = L.u16(0x1200 + L.addr('p_x'))
    L.w16(0x1300 + L.addr('p_x'), px + 45)
    L.w16(0x1300 + L.addr('p_hp'), 1)
    log(string.format('P2 close (P1 x=%d), HP 1', px))
  end
  L.w16(L.D.pad1, seq[t + 1] or 0)
  t = t + 1
  if n >= maxf then log('END'); if logf then logf:close() end; emu.stop(0) end
end, emu.eventType.endFrame)
