-- (USF2 c) every Options / Backup page: title -> mode menu -> OPTION (shot) -> BUTTON CONFIG (shot) -> back ->
-- SCREEN ADJUST (shot) -> back -> mode menu -> BACKUP (shot) -> SAVE DATA (result shot) -> LOAD DATA (result shot).
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local n, phase, age = 0, 'boot', 0
local p1 = {}
local function g(nm) return L.u16(L.addr(nm)) end
local function go(p) phase = p; age = 0; print(string.format('PHASE %s n=%d menu=%d', p, n, g('g_menu'))) end
emu.addEventCallback(function()
  n = n + 1; age = age + 1; p1 = {}
  local m = g('g_menu')
  if phase == 'boot' then if m == 1 and n > 200 and n % 8 < 3 then p1.start = true end; if m == 2 then go('title') end
  elseif phase == 'title' then if age > 70 and age < 74 then p1.start = true end; if m == 3 then go('mode') end
  elseif phase == 'mode' then
    if age == 45 then L.w16(L.addr('g_modecur'), 3) end
    if age >= 60 and age < 63 then p1.a = true end
    if m == 5 then go('opt') end
  elseif phase == 'opt' then
    if age == 40 then L.shot('options_0') end
    if age == 50 then L.w16(L.addr('g_optcur'), 6) end
    if age >= 60 and age < 63 then p1.a = true end
    if age == 110 then L.shot('options_1_buttons') end
    if age >= 120 and age < 123 then p1.start = true end
    if age == 170 then L.shot('options_back') ; L.w16(L.addr('g_optcur'), 7) end
    if age >= 180 and age < 183 then p1.a = true end
    if age == 230 then L.shot('options_2_adjust') end
    if age >= 240 and age < 243 then p1.start = true end
    if age >= 290 and age < 293 then p1.b = true end
    if m == 3 and age > 295 then go('mode2') end
  elseif phase == 'mode2' then
    if age == 30 then L.w16(L.addr('g_modecur'), 4) end
    if age >= 40 and age < 43 then p1.a = true end
    if age == 90 then L.shot('backup_0') end
    if age >= 100 and age < 103 then p1.a = true end
    if age == 160 then L.shot('backup_save_result') end
    if age == 260 then L.shot('backup_after') end
    if age == 270 then L.w16(L.addr('g_backupcur'), 1) end
    if age == 300 then L.shot('backup_1') end
    if age >= 310 and age < 313 then p1.a = true end
    if age == 370 then L.shot('backup_load_result') end
    if age == 470 then emu.stop(0) end
  end
  if n > 20000 then emu.stop(1) end
end, emu.eventType.endFrame)
emu.addEventCallback(function() emu.setInput(p1, 0, 0) end, emu.eventType.inputPolled)
