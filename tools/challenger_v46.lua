-- challenger.lua: SSF2T Arcade -> fight -> P2 presses Start mid-fight -> the challenger select.
-- title -> mode menu (Arcade) -> speed panel (A) -> select (P1 Y) -> VS -> fight; at fight age 300 P2 Start.
-- At every select entry: shots every 2 fields for the first 90 fields, then every 10 up to 400 (s<entry>_<age>),
-- a SEL line every 10 fields (bright, g_selstage, g_menu, mean of the screen not needed: the shots are checked offline).
-- Second entry (the challenger): both pads pick with Y (and the speed panel with A) -> VS -> fight; END at fight age 200.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local n, phase, age, lastm, entries = 0, 'boot', 0, -1, 0
local p1, p2 = {}, {}
pressed, held = false, 0
local versus = os.getenv('SFC_ROUTE') == 'versus'   -- Versus from the mode menu instead (both pick in entry 1)
local endroute = os.getenv('SFC_ROUTE') == 'end'
local controute = os.getenv('SFC_ROUTE') == 'continue'   -- P1 loses the first fight, presses Start on the Continue screen at SFC_CONT_AT fields -> select   -- the challenger match is won by P1 -> NativeChallengeEndL's select (entry 3)
local function g(nm) return L.u16(L.addr(nm)) end
local function go(p) phase = p; age = 0; print(string.format('PHASE %s n=%d menu=%d', p, n, g('g_menu'))) end
emu.addEventCallback(function()
  n = n + 1; age = age + 1; p1 = {}; p2 = {}
  local m = g('g_menu')
  if m ~= lastm then print(string.format('n=%d menu=%d bright=%d', n, m, emu.read(L.addr('bright'), L.W))); lastm = m end
  if phase == 'boot' then
    if m == 1 and n > 200 and n % 8 < 3 then p1.start = true end
    if m == 2 then go('title') end
  elseif phase == 'title' then
    if age > 70 and age < 74 then p1.start = true end
    if m == 3 then go('mode') end
  elseif phase == 'mode' then
    if age == 30 then L.w16(L.addr('g_modecur'), versus and 1 or 0) end
    if age >= 60 and age < 63 then p1.a = true end
    if m == 4 then entries = entries + 1; go('select') end
  elseif phase == 'select' then
    if (age <= 90 and age % 2 == 0) or (age <= 400 and age % 10 == 0) then L.shot(string.format('s%d_%03d', entries, age)) end
    if age % 10 == 0 then
      print(string.format('SEL e=%d age=%d bright=%d selstage=%d menu=%d', entries, age, emu.read(L.addr('bright'), L.W), g('g_selstage'), m))
    end
    if age > 100 and age % 40 < 3 then
      if g('g_selstage') ~= 0 then p1.a = true; if entries == 2 or versus then p2.a = true end
      else p1.y = true; if entries == 2 or versus then p2.y = true end end
    end
    if m == 6 and age > 1 then go('vs') end
    if m == 0 and age > 1 then go('fight') end
  elseif phase == 'vs' then
    if age == 30 then L.shot(string.format("vs%d", entries)) end
    if age % 50 == 0 then L.shot(string.format("v%d_%04d", entries, age)) end
    if age % 25 == 0 then print(string.format('VS e=%d age=%d bright=%d vsready=%d portjob=%d shown=%04x,%04x vst=%d', entries, age,
      emu.read(L.addr('bright'), L.W), g('g_vsready'), g('g_portjob'), g('g_portshown'), L.u16(L.addr('g_portshown') + 2), g('g_vst'))) end
    if m == 0 then go('fight') end
    if m == 4 then entries = entries + 1; go('select') end
  elseif phase == 'fight' then
    if age == 200 then L.shot(string.format('fight%d', entries)) end
    if entries == 1 and not versus and not controute and age >= 300 and age < 304 then p2.start = true end
    if controute and entries == 1 and m == 0 and age > 30 then
      local hp = L.u16(0x1200 + L.addr('p_hp')); if hp > 1 and hp < 0x8000 then L.w16(0x1200 + L.addr('p_hp'), 1) end
    end
    if controute and entries == 1 and m ~= 0 and age > 60 then phase = 'cont'; age = 0; print(string.format('PHASE cont n=%d menu=%d', n, m)) end
    if controute and entries >= 2 and age > 200 then print(string.format('END entries=%d', entries)); emu.stop(0) end
    if entries == 1 and age > 300 and age % 4 == 0 and age < 600 then L.shot(string.format('j_%03d_m%02d', age, m)) end
    if m == 4 then entries = entries + 1; go('select') end
    if endroute and entries == 2 and m == 0 and age > 30 then
      local hp = L.u16(0x1300 + L.addr('p_hp')); if hp > 1 and hp < 0x8000 then L.w16(0x1300 + L.addr('p_hp'), 1) end; p1.right = true; if age % 12 < 3 then p1.y = true end
    end
    if endroute and entries == 2 and age % 100 == 0 then L.shot(string.format('e2_%04d_m%02d', age, m)) end
    if endroute and entries == 2 and m ~= 0 and age > 60 then phase = 'after'; age = 0; print(string.format('PHASE after n=%d menu=%d', n, m)) end
    if age > 200 and (entries >= 2 or versus) and not endroute then print(string.format('END entries=%d', entries)); emu.stop(0) end
  end
  if phase == 'cont' then
    local at = tonumber(os.getenv('SFC_CONT_AT') or '200')
    local l2 = math.max(L.u16(L.addr('str_left')), L.u16(L.addr('str_left') + 2), L.u16(L.addr('str_left') + 4))
    if os.getenv('SFC_CONT_VOICE') and age > 100 and l2 > tonumber(os.getenv('SFC_CONT_VOICE')) and not pressed then
      pressed = true; held = 3; print(string.format('CONTPRESS age=%d left2=%d', age, l2))
    end
    if held and held > 0 then p1.start = true; held = held - 1 end
    if age % 5 == 0 then print(string.format('CONT age=%d menu=%d bright=%d rcv=%d left=%d,%d,%d', age, m, emu.read(L.addr('bright'), L.W), emu.read(L.addr('spc_rcv'), L.W), L.u16(L.addr('str_left')), L.u16(L.addr('str_left') + 2), L.u16(L.addr('str_left') + 4))) end
    if not os.getenv('SFC_CONT_VOICE') and age >= at and age % 30 < 3 then p1.start = true end
    if age % 20 == 0 then L.shot(string.format('c_%04d_m%02d', age, m)) end
    if m == 4 and age > 1 then entries = entries + 1; go('select') end
    if m == 0 and age > 1 then go('fight') end
  end
  if phase == 'after' then
    if age % 50 == 0 then L.shot(string.format('a_%04d_m%02d', age, m)); print(string.format('AFTER age=%d menu=%d bright=%d', age, m, emu.read(L.addr('bright'), L.W))) end
    if m == 4 and age > 1 then entries = entries + 1; go('select') end
    if m == 0 and age > 30 then go('fight') end
  end
  if endroute and entries == 3 and phase == 'select' and age >= 200 then print('END entries=3'); emu.stop(0) end
  if n > tonumber(os.getenv('SFC_MAXN') or '9000') then print('TIMEOUT phase=' .. phase); emu.stop(1) end
end, emu.eventType.endFrame)
emu.addEventCallback(function() emu.setInput(p1, 0, 0); emu.setInput(p2, 0, 1) end, emu.eventType.inputPolled)
