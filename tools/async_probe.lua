-- async_probe.lua (rebuilt 2026-12-06; the original build/continue-20261104-turbo/async_probe.lua was lost in the
-- 2026-11-17 disk cleanup). Read-only monitor of the ASYNC_TURBO scheduler (src/snesport/async_turbo.asm), loaded by
-- fifo_probe.lua (dofile) next to tests/stress_gate.lua via SFC_PROBE. It prints ONE line when the script ends:
--   ASYNC frames=F base_due=D max_base=M base_drop=B tail_nmis=T extra_due=E extra_drop=X
-- Sampled in this probe's endFrame callback (Mesen endFrame = scanline 225). The probe is loaded after the test
-- script, so in the field where stress_gate calls emu.stop its callback runs first and the probe's does not: the
-- last sample is the field BEFORE the stop field.
-- F  = endFrame callbacks run (boot + opening + entering + settle + gate fields, minus the stop field)
-- D  = g_base_due at the last sample (base ticks queued by AsyncQueueFrameL, not yet run by PreTick / Tail)
-- M  = the largest g_base_due over all samples
-- T  = g_tail_nmis at the last sample (NMIs that hit a running Tail tick; never cleared = cumulative since power-on)
-- Read at the stop (scriptEnded, run synchronously by guarded_run's emu.stop):
-- B  = g_base_drop (base ticks discarded above the 8-tick cap; cleared by AsyncResetL)
-- E  = g_tdebt (pending extra Turbo ticks; = the gate's "pending=..->E")
-- X  = st_tdrop $079A (extra ticks dropped at debt 8; cleared by StatsClear when the gate starts)
-- Consumers: ref/review-hardware-fix-speed.py and build/continue-20261105-combo/live-speed/review_integrated_speed.py
-- parse this line (base_drop must be 0; max_base is reported as the base-debt peak).
-- Checked against the recorded v44 release gates: see /mnt/data/sfc-usf2-front/checks/PROBE.md.
-- SFC_ASYNC_DEBUG=1 also writes $SFC_OUT/async_debug_<tag>.txt (the alternative read points, for that check).
-- Not rebuilt: the original's oracle-replay mode ("ASYNC REPLAY captured 600 ticks with tailNMIs=N" + ticks.tsv,
-- RNG + per-player state per logical tick), used only by the 2026-11-04 postko replay-0-4 / replay-1-2 runs.
-- Symbols: one read of the .sym plus a C-level search per name (guarded_run loads every script in ONE main chunk
-- with Mesen's 1 s script limit; a Lua line loop over the 93k-line .sym here would add to that under machine load).
local S = {}
do
  local fh = assert(io.open((assert(os.getenv('SFC_SYM'), 'SFC_SYM')), 'r'))
  local text = '\n' .. fh:read('a') .. '\n'
  fh:close()
  for _, k in ipairs({'g_base_due', 'g_base_drop', 'g_tail_nmis', 'g_tdebt'}) do
    local a = text:match('\n(%x%x%x%x%x%x%x%x) ' .. k .. '\r?\n')
    S[k] = a and tonumber(a, 16)
  end
end
local W = emu.memType.snesWorkRam
local function u(a) return emu.read(a, W) | (emu.read(a + 1, W) << 8) end
local function g(k) return u(assert(S[k], 'missing symbol ' .. k .. ' (not an ASYNC_TURBO build?)')) end
for _, k in ipairs({'g_base_due', 'g_base_drop', 'g_tail_nmis', 'g_tdebt'}) do assert(S[k], 'missing symbol ' .. k) end
local ST_TDROP = 0x079A                        -- main.asm .DEFINE st_tdrop $079A
local frames, maxBase, finished = 0, 0, false
local lastBase, lastTail, lastDebt = 0, 0, 0
emu.addEventCallback(function()
  if finished then return end
  frames = frames + 1
  lastBase, lastTail, lastDebt = g('g_base_due'), g('g_tail_nmis'), g('g_tdebt')
  if lastBase > maxBase then maxBase = lastBase end
end, emu.eventType.endFrame)
emu.addEventCallback(function()
  if finished then return end
  finished = true
  print(string.format('ASYNC frames=%d base_due=%d max_base=%d base_drop=%d tail_nmis=%d extra_due=%d extra_drop=%d',
    frames, lastBase, maxBase, g('g_base_drop'), lastTail, g('g_tdebt'), u(ST_TDROP)))
  if os.getenv('SFC_ASYNC_DEBUG') == '1' then
    local tag = os.getenv('SFC_TAG') or 'run'
    local f = io.open(assert(os.getenv('SFC_OUT')) .. '/async_debug_' .. tag .. '.txt', 'w')
    if f then
      f:write(string.format('at_stop base_due=%d tail_nmis=%d tdebt=%d | last_sample base_due=%d tail_nmis=%d tdebt=%d\n',
        g('g_base_due'), g('g_tail_nmis'), g('g_tdebt'), lastBase, lastTail, lastDebt))
      f:close()
    end
  end
end, emu.eventType.scriptEnded)
