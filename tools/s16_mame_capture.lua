-- MAME autoboot script: capture live Sega System 16B video RAM and screenshots for the S16 port tools.
-- Usage:
--   S16_OUT=/tmp/s16cap S16_FRAMES=900,1800 mame -rompath game goldnaxe -video none -sound none -nothrottle \
--        -autoboot_script tools/s16_mame_capture.lua
-- (MAME's Lua sandbox may not expose os.getenv on every build; edit OUT/FRAMES below if needed.)
-- The script inserts a coin and presses 1P Start, then at each frame in FRAMES writes:
--   <OUT>/f<frame>_{paletteram,textram,tileram,sprites,workram}.bin and <OUT>/f<frame>.png
-- Those files are the direct input of tools/s16_gfx.py (preview/validation) and tree/s16/goldenaxe/state.

local OUT = (os and os.getenv and os.getenv("S16_OUT")) or "/tmp/s16cap"
local FRAMES_ENV = (os and os.getenv and os.getenv("S16_FRAMES")) or "900,1800"
local FRAMES = {}
for tok in string.gmatch(FRAMES_ENV, "[^,]+") do FRAMES[tonumber(tok)] = true end

local m = manager.machine
local scr = m.screens[":screen"]
local svc = m.ioport.ports[":SERVICE"].fields
local shares = {":workram", ":textram", ":tileram", ":paletteram", ":sprites"}
local n = 0

local function dump(tag)
  for _, s in ipairs(shares) do
    local sh = m.memory.shares[s]
    local out = assert(io.open(OUT .. "/" .. tag .. "_" .. s:sub(2) .. ".bin", "wb"))
    local buf = {}
    for i = 0, sh.size - 1 do buf[#buf + 1] = string.char(sh:read_u8(i)) end
    out:write(table.concat(buf))
    out:close()
  end
  pcall(function() scr:snapshot(OUT .. "/" .. tag .. ".png") end)
end

emu.register_frame_done(function()
  n = n + 1
  if n == 60 then svc["Coin 1"]:set_value(1) end
  if n == 64 then svc["Coin 1"]:set_value(0) end
  if n == 90 then svc["1 Player Start"]:set_value(1) end
  if n == 94 then svc["1 Player Start"]:set_value(0) end
  if FRAMES[n] then dump(string.format("f%d", n)) end
  local done = true
  for f, _ in pairs(FRAMES) do if n < f then done = false end end
  if done then m:exit() end
end, "s16cap")
