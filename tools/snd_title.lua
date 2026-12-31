-- (USF2 SNDE) power-on idle through the boot text, logos, intro movie and the title (no input): movies (FM_STAT),
-- menus, every sound play (SndPlayPanL / SndComL: id, movie field fm_ctr), the S-DSP key-ons (SRCN, pitch), the
-- U2 uploads (logo / intro package, the trickle per job: first / last upload), the title's DEMO restore start.
-- SFC_END = last field (default 3700); SFC_SNDLOG = log file; SFC_SHOTS = fields to screenshot.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local stop = tonumber(os.getenv('SFC_END') or '3700')
local shots = {}
for e in (os.getenv('SFC_SHOTS') or ''):gmatch('[^,]+') do shots[tonumber(e)] = true end
local syms = {}
for line in io.lines(assert(os.getenv('SFC_SYM'))) do
  local bk, ad, k = line:match('^(%x%x):(%x%x%x%x) (%S+)$')
  if k then syms[k] = tonumber(bk .. ad, 16) end
end
local logf = os.getenv('SFC_SNDLOG') and assert(io.open(os.getenv('SFC_SNDLOG'), 'w'))
local n, movie, last_menu = 0, 0, -1
local FM = 0x1E5C0
local function fm(k) return L.u16(FM + k) end
local function log(s)
  s = string.format('n=%d %s', n, s)
  print(s)
  if logf then logf:write(s .. '\n'); logf:flush() end
end
local function reg(r) return emu.getState()['cpu.' .. r] end
local function ctr() return L.u16(0x14) end      -- fm_ctr (the movie's direct page = 0)
local function hook(k, fn)
  local pc = syms[k]
  if pc then emu.addMemoryCallback(fn, emu.callbackType.exec, pc, pc, emu.cpuType.snes, emu.memType.snesMemory) end
end
hook('SndPlayPanL', function() log(string.format('PLAY id=%d pan=%02X field=%d', reg('a') & 0xFF, reg('x') & 0xFF, ctr())) end)
hook('SndComL', function() log(string.format('SndComL id=%d', reg('a') & 0xFF)) end)
for _, k in ipairs({'U2SndLogoL', 'U2SndIntroL', 'SndIntroL', 'SndTitleRestoreL', 'U2MsuUploadL'}) do
  local once = (k == 'SndTitleRestoreL')
  local seen = false
  hook(k, function() if not (once and seen) then seen = true; log(k) end end)
end
local tj, tlast = -1, nil
hook('U2WramUploadL', function()
  local j = L.u16(0x15FF0)                    -- U2SND_WSTATE ($7F:5FF0) job offset
  local s = string.format('TRICKLE job=%d aram=$%04X wram=$%04X n=%d field=%d', j // 8, reg('a'), reg('x'), reg('y'), ctr())
  if j ~= tj then log(s); tj = j end
  tlast = s
end)
emu.addMemoryCallback(function(address, value)
  local r = emu.read(0xF2, emu.memType.spcMemory)
  if r ~= 0x4C then return end
  for v = 0, 7 do
    if value & (1 << v) ~= 0 then
      local d = function(x) return emu.read(v * 16 + x, emu.memType.spcDspRegisters) end
      log(string.format('KON v%d srcn=%d pitch=%04X vol=%d/%d field=%d', v, d(4), d(2) | (d(3) << 8), d(0), d(1), ctr()))
    end
  end
end, emu.callbackType.write, 0xF3, 0xF3, emu.cpuType.spc, emu.memType.spcMemory)
emu.addEventCallback(function()
  n = n + 1
  local mv = fm(22)
  if mv ~= movie then
    if mv == 1 then log(string.format('MOVIE start id=$%X', fm(16)))
    else
      if tlast then log('last ' .. tlast); tlast = nil end
      log(string.format('MOVIE end id=$%X late=%d maxend=%d shown=%d works=%d nframes=%d skip=%d cgbad=%d vrlate=%d',
        fm(16), fm(0), fm(2), fm(4), fm(6), fm(12), fm(14), fm(24), fm(26)))
    end
    movie = mv
  end
  local m = L.u16(L.addr('g_menu'))
  if m ~= last_menu then log(string.format('MENU %d -> %d', last_menu, m)); last_menu = m end
  if shots[n] then L.shot(string.format('t%05d', n)) end
  if n >= stop then log('END nto=' .. emu.read(0x1881, L.W) .. ' dead=' .. emu.read(0x1880, L.W)); if logf then logf:close() end; emu.stop(0) end
end, emu.eventType.endFrame)
