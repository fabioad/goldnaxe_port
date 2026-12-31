#!/usr/bin/env python3
"""(USF2 SNDE) record a ROM's audio output (S-DSP + MSU-1, Mesen2's WaveRecord, real time) while a Lua script drives it.
The Mesen core runs through ctypes (the private copy mesen-f3 / mesen-f4: MESEN_COPY); the script must not use io / os
(the DLL path has no allowIoOsAccess): rec.py fills in the addresses from the .sym and passes the script text.
usage: rec.py <rom.sfc> <out.wav> <seconds> <title|erwin>"""
import ctypes, os, re, sys, time
from pathlib import Path

rom, wav, secs, kind = sys.argv[1], sys.argv[2], float(sys.argv[3]), sys.argv[4]
copy = os.environ.get('MESEN_COPY', 'mesen-f3')
home = f'@@ROOT@@/inputs/mnt/data/sfc-usf2-front/{copy}'
sym = {}
for line in open(rom[:-4] + '.sym'):
    m = re.match(r'^([0-9a-f]{2}):([0-9a-f]{4}) (\S+)$', line.strip())
    if m:
        sym[m.group(3)] = int(m.group(1) + m.group(2), 16)
    m = re.match(r'^([0-9a-f]{8}) (\S+)$', line.strip())
    if m:
        sym[m.group(2)] = int(m.group(1), 16)

TITLE = 'emu.addEventCallback(function() end, emu.eventType.endFrame)\n'
ERWIN = '''
local W = emu.memType.snesWorkRam
local function w16(a, v) emu.write(a, v & 255, W); emu.write(a + 1, (v >> 8) & 255, W) end
local function u16(a) return emu.read(a, W) | (emu.read(a + 1, W) << 8) end
local n, t, loaded = 0, nil, 0
emu.addMemoryCallback(function() loaded = loaded + 1 end, emu.callbackType.exec, {done}, {done}, emu.cpuType.snes, emu.memType.snesMemory)
local seq = {{}}
local function add(w, k) for _ = 1, k do seq[#seq + 1] = w end end
add(0, 20); add(0x0010, 3); add(0, 60)
add(0x0100, 3); add(0x0400, 3); add(0x0500, 2); add(0x0500 | 0x4060, 6); add(0, 90)
add(0x4000, 3); add(0, 40)
local hit = #seq
add(0x8000, 3); add(0, 30); add(0x4000, 3); add(0, 30)
local hp1 = false
emu.addEventCallback(function()
  n = n + 1
  if n == 30 then w16(0x0752, 18 | (5 << 8)) end
  if n == 150 then w16({nointro}, 1); w16({noclamp}, 1); w16({x1}, 520); w16({x2}, 900); w16({cam}, 520); w16({reset}, 1); loaded = 0 end
  if t == nil and n > 150 and loaded >= 1 then t = 0 end
  w16(0x070C, 1); w16(0x070E, 0); w16(0x0710, 0)
  if t == nil then return end
  if t < hit then w16(0x1300 + {px}, 900)
  elseif not hp1 then hp1 = true; local px = u16(0x1200 + {px}); w16(0x1300 + {px}, px + 45); w16(0x1300 + {hp}, 1) end
  w16(0x070E, seq[t + 1] or 0)
  t = t + 1
end, emu.eventType.endFrame)
'''
script = TITLE if kind == 'title' else ERWIN.format(
    done=sym['snd_match_done'], nointro=sym['g_nointro'], noclamp=sym['g_dbgnoclamp'], x1=sym['g_dbgx1'],
    x2=sym['g_dbgx2'], cam=sym['g_dbgcam'], reset=sym['g_dbgreset'], px=sym['p_x'], hp=sym['p_hp'])
core = ctypes.CDLL(f'{home}/MesenCore.so')
core.InitDll()
core.InitializeEmu.argtypes = [ctypes.c_char_p, ctypes.c_void_p, ctypes.c_void_p, ctypes.c_bool, ctypes.c_bool,
                               ctypes.c_bool, ctypes.c_bool]
core.InitializeEmu(home.encode(), None, None, False, True, True, True)
core.LoadRom.argtypes = [ctypes.c_char_p, ctypes.c_char_p]
core.LoadRom.restype = ctypes.c_bool
assert core.LoadRom(rom.encode(), None), 'LoadRom failed'
core.InitializeDebugger()
core.LoadScript.argtypes = [ctypes.c_char_p, ctypes.c_char_p, ctypes.c_char_p, ctypes.c_int32]
core.LoadScript.restype = ctypes.c_int32
sid = core.LoadScript(b'snde', b'', script.encode(), -1)
print('script id', sid)
core.WaveRecord.argtypes = [ctypes.c_char_p]
core.WaveRecord(wav.encode())
time.sleep(secs)
core.WaveStop()
core.Stop()
core.Release()
print('wrote', wav)
