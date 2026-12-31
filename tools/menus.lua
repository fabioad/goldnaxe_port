-- title -> mode menu shot -> options (cursor forced to 3) shots -> back -> Arcade -> fight -> pause shot
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local n, phase, age = 0, 'boot', 0
local p1 = {}
local function g(nm) return L.u16(L.addr(nm)) end
local function go(p) phase = p; age = 0 end
emu.addEventCallback(function()
  n = n + 1; age = age + 1; p1 = {}
  local m = g('g_menu')
  if phase == 'boot' then if m == 1 and n > 200 and n % 8 < 3 then p1.start = true end; if m == 2 then go('title') end
  elseif phase == 'title' then if age > 70 and age < 74 then p1.start = true end; if m == 3 then go('mode') end
  elseif phase == 'mode' then
    if age == 40 then L.shot('mode') end
    if age == 45 then L.w16(L.addr('g_modecur'), 3) end
    if age >= 60 and age < 63 then p1.a = true end
    if m == 5 then go('opt') end
  elseif phase == 'opt' then
    if age == 40 then L.shot('options') end
    if age >= 50 and age < 53 then p1.b = true end
    if m == 3 and age > 55 then go('mode2') end
  elseif phase == 'mode2' then
    if age == 30 then L.w16(L.addr('g_modecur'), 4) end
    if age >= 40 and age < 43 then p1.a = true end
    if age == 90 then L.shot('backup') end
    if age >= 100 and age < 103 then p1.b = true end
    if age == 140 then L.w16(L.addr('g_modecur'), 0) end
    if age >= 150 and age < 153 then p1.a = true end
    if m == 4 then go('sel') end
  elseif phase == 'sel' then
    if age % 40 == 0 then p1.y = true end
    if m == 0 then go('fight') end
  elseif phase == 'fight' then
    if age == 400 then p1.start = true end
    if age == 440 then L.shot('pause'); emu.stop(0) end
  end
  if n > 20000 then emu.stop(1) end
end, emu.eventType.endFrame)
emu.addEventCallback(function() emu.setInput(p1, 0, 0) end, emu.eventType.inputPolled)
