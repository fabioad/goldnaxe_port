-- (USF2 d) select routes without the speed panel: SFC_ROUTE = arcade | versus | training | challenger.
-- title -> mode menu (cursor set) -> select: shots every 2 fields for the first 90 fields of each select entry
-- (s<entry>_<age>), g_selstage logged (must stay 0), picks with Y, then VS / fight shots; stops in the fight.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local route = os.getenv('SFC_ROUTE') or 'arcade'
local mode = ({arcade = 0, versus = 1, training = 2, challenger = 0})[route]
local n, phase, age, lastm, entries, fights = 0, 'boot', 0, -1, 0, 0
local p1, p2 = {}, {}
local function g(nm) return L.u16(L.addr(nm)) end
local function go(p) phase = p; age = 0; print(string.format('PHASE %s n=%d menu=%d', p, n, g('g_menu'))) end
local maxstage = 0
emu.addEventCallback(function()
  n = n + 1; age = age + 1; p1 = {}; p2 = {}
  local m = g('g_menu')
  if m ~= lastm then print(string.format('n=%d menu=%d turbo=%d', n, m, g('g_turbo'))); lastm = m end
  if phase == 'boot' then
    if m == 1 and n > 200 and n % 8 < 3 then p1.start = true end
    if m == 2 then go('title') end
  elseif phase == 'title' then
    if age > 70 and age < 74 then p1.start = true end
    if m == 3 then go('mode') end
  elseif phase == 'mode' then
    if age == 30 then L.w16(L.addr('g_modecur'), mode) end
    if age >= 60 and age < 63 then p1.a = true end
    if m == 4 then entries = entries + 1; go('select') end
  elseif phase == 'select' then
    local st = g('g_selstage'); if st > maxstage then maxstage = st end
    if (age <= 90 and age % 2 == 0) or (age <= 400 and age % 10 == 0) then L.shot(string.format('s%d_%03d', entries, age)) end
    if age % 50 == 0 then print(string.format('SEL age=%d bright=%d selok=%d selneed=%d', age, emu.read(L.addr('bright'), L.W), g('g_selok'), g('g_selneed'))) end
    if age > 100 and age % 40 < 3 then p1.y = true; if mode == 1 or (route == 'challenger' and entries == 2) then p2.y = true end end
    if m == 6 and age > 1 then go('vs') end
    if m == 0 and age > 1 then go('fight') end
  elseif phase == 'vs' then
    if age == 30 then L.shot(string.format('vs%d', entries)) end
    if m == 0 then go('fight') end
    if m == 4 then entries = entries + 1; go('select') end
  elseif phase == 'fight' then
    if age == 200 then L.shot(string.format('fight%d', entries)) end
    if route == 'challenger' and entries == 1 and age >= 300 and age < 304 then p2.start = true end
    if m == 4 then entries = entries + 1; go('select') end
    if age > 320 and not (route == 'challenger' and entries == 1) then
      print(string.format('END maxstage=%d entries=%d turbo=%d', maxstage, entries, g('g_turbo'))); emu.stop(0)
    end
  end
  if n > 9000 then print('TIMEOUT phase=' .. phase); emu.stop(1) end
end, emu.eventType.endFrame)
emu.addEventCallback(function() emu.setInput(p1, 0, 0); emu.setInput(p2, 0, 1) end, emu.eventType.inputPolled)
