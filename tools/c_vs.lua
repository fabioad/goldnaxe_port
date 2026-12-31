-- (USF2 c) c_vs.lua = c_route.lua for Versus mode (two humans; SFC_MODE=1): select both, stage select, fight, RESULT.
-- (copied from) real Arcade route: title -> mode menu (Arcade) -> speed -> select (P1 Ryu, A) -> colour (A) -> VS -> fight.
-- SFC_WIN=1: the CPU's health is held at 1 and P1 mashes punches -> P1 wins -> win quote -> next VS / fight.
-- else: P1's health is held at 1 and P1 stands still -> loses -> Continue -> (name entry) -> Game Over.
-- SFC_SCORE=n (hex BCD word) = P1's score at the fight start (name entry); SFC_EVERY / SFC_END: shot period / stop.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local win = os.getenv('SFC_WIN') == '1'
local every = tonumber(os.getenv('SFC_EVERY') or '20')
local stop = tonumber(os.getenv('SFC_END') or '6000')
local score = tonumber(os.getenv('SFC_SCORE') or '0')
local n, phase, age, lastm, fights = 0, 'boot', 0, -1, 0
local p1, p2 = {}, {}
local function g(nm) return L.u16(L.addr(nm)) end
local function go(p) phase = p; age = 0; print(string.format('PHASE %s n=%d menu=%d', p, n, g('g_menu'))) end
emu.addEventCallback(function()
  n = n + 1; age = age + 1; p1 = {}; p2 = {}
  local m = g('g_menu')
  if m ~= lastm then print(string.format('n=%d menu=%d', n, m)); lastm = m end
  if phase == 'boot' then
    if m == 1 and n > 200 and n % 8 < 3 then p1.start = true end
    if m == 2 then go('title') end
  elseif phase == 'title' then
    if age > 70 and age < 74 then p1.start = true end
    if m == 3 then go('mode') end
  elseif phase == 'mode' then
    if age == 30 then L.w16(L.addr('g_modecur'), 1) end
    if age > 60 and age % 40 < 3 then p1.a = true end
    if m == 4 then go('speed') end
  elseif phase == 'speed' then
    if age > 40 and age % 40 < 3 and g('g_selstage') == 1 then p1.a = true; p2.a = true end
    if g('g_selstage') == 0 then go('select') end
  elseif phase == 'select' then
    if age > 60 and age % 40 < 3 then p1.y = true; p2.y = true end
    if m == 0 then go('fight') end
  elseif phase == 'fight' then
    if score > 0 and m == 0 then L.w16(L.addr('sc_tot'), score); L.w16(L.addr('sc_tot') + 2, score) end
    if m == 0 and age > 30 then
      if win then
        L.w16(0x1300 + L.addr('p_hp'), 1)
        p1.right = true; if age % 12 < 3 then p1.y = true end
      else
        L.w16(0x1200 + L.addr('p_hp'), 1)
      end
    end
    if m ~= 0 and age > 60 then fights = fights + 1; go('after') end
  elseif phase == 'after' then
    if m == 0 and age > 30 then go('fight') end
  end
  if (phase == 'after' or (phase == 'fight' and age < 40)) and n % every == 0 then
    L.shot(string.format('f%05d_m%02d', n, m))
  end
  if phase == 'fight' and age > 30 and age % 300 == 0 then L.shot(string.format('f%05d_m%02d_fight', n, m)) end
  if n >= stop then print('END fights=' .. fights); emu.stop(0) end
end, emu.eventType.endFrame)
emu.addEventCallback(function() emu.setInput(p1, 0, 0); emu.setInput(p2, 0, 1) end, emu.eventType.inputPolled)
