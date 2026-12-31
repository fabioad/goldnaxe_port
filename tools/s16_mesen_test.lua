-- Mesen2 headless test for the S16 SNES demo ROM (run with --testrunner --enableStdout).
-- Captures screen 0 (play) at frame 20, presses Start for 4 frames, captures screen 1 (select) at frame 40.
local out = (os and os.getenv and os.getenv("S16_SHOT_OUT")) or "/tmp"
local W = emu.memType.snesWorkRam
local n, phase = 0, 0
local p1 = {}
emu.addEventCallback(function() emu.setInput(p1, 0, 0) end, emu.eventType.inputPolled)
emu.addEventCallback(function()
  n = n + 1
  p1 = {}
  if phase == 0 and n == 20 then
    local h = assert(io.open(out .. "/s16_snes_play.png", "wb")); h:write(emu.takeScreenshot()); h:close()
    print(string.format("s16 frame %d cur_screen=%d", n, emu.read(0x0C, W)))
    phase = 1
  elseif phase == 1 and n >= 20 and n < 24 then
    p1 = {start = true}
  elseif phase == 1 and n == 24 then
    phase = 2
  elseif phase == 2 and n == 40 then
    local h = assert(io.open(out .. "/s16_snes_select.png", "wb")); h:write(emu.takeScreenshot()); h:close()
    print(string.format("s16 frame %d cur_screen=%d", n, emu.read(0x0C, W)))
    emu.stop(0)
  end
end, emu.eventType.endFrame)
