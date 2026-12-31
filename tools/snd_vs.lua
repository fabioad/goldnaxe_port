-- (USF2 SNDE) VS -> fight timing: title -> mode (SFC_ROUTE arcade | versus) -> select (picks with Y) -> on the VS
-- screen's first field g_selp is set to SFC_SELP "p1,p2" (versus) / "p1" (arcade: P1 only) before VsPreloadL (VS field
-- 60) reads it. Logs the field of: VS entry (g_menu 6), VsPreloadL / U2SndExtraL / U2MsuUploadL / snd_match_done, the
-- fight (g_menu 0) and the first logic tick (g_ticks moves). Optional SFC_RUNF: keep running the fight that many fields.
local L = dofile('/home/oldman/sfc/src/snesport/tests/lib.lua')
local route = os.getenv('SFC_ROUTE') or 'arcade'
local mode = ({arcade = 0, versus = 1})[route]
local sp1, sp2 = (os.getenv('SFC_SELP') or '17'):match('(%d+),?(%d*)')
local runf = tonumber(os.getenv('SFC_RUNF') or '120')
local syms = {}
for line in io.lines(assert(os.getenv('SFC_SYM'))) do
  local bk, ad, k = line:match('^(%x%x):(%x%x%x%x) (%S+)$')
  if k then syms[k] = tonumber(bk .. ad, 16) end
end
local n, phase, age, lastm = 0, 'boot', 0, -1
local p1, p2 = {}, {}
local vs0, tick0
local function g(nm) return L.u16(L.addr(nm)) end
local function log(s) print(string.format('n=%d %s', n, s)) end
local function go(p) phase = p; age = 0; log('PHASE ' .. p) end
local function hook(k, fn)
  local pc = syms[k]
  if pc then emu.addMemoryCallback(fn, emu.callbackType.exec, pc, pc, emu.cpuType.snes, emu.memType.snesMemory) end
end
for _, k in ipairs({'VsPreloadL', 'SndMatchL', 'U2SndExtraL', 'U2MsuUploadL', 'snd_match_done'}) do
  hook(k, function() log(k .. (vs0 and string.format(' vs+%d', n - vs0) or '')) end)
end
emu.addEventCallback(function()
  n = n + 1; age = age + 1; p1 = {}; p2 = {}
  local m = g('g_menu')
  if m ~= lastm then log(string.format('menu=%d%s', m, vs0 and string.format(' vs+%d', n - vs0) or '')); lastm = m end
  if phase == 'boot' then
    if m == 1 and n > 200 and n % 8 < 3 then p1.start = true end
    if m == 2 then go('title') end
  elseif phase == 'title' then
    if age > 70 and age < 74 then p1.start = true end
    if m == 3 then go('mode') end
  elseif phase == 'mode' then
    if age == 30 then L.w16(L.addr('g_modecur'), mode) end
    if age >= 60 and age < 63 then p1.a = true end
    if m == 4 then go('select') end
  elseif phase == 'select' then
    if age > 100 and age % 40 < 3 then p1.y = true; if mode == 1 then p2.y = true end end
    if m == 6 then
      vs0 = n
      L.w16(L.addr('g_selp'), tonumber(sp1))
      if sp2 ~= '' then L.w16(L.addr('g_selp') + 2, tonumber(sp2)) end
      log(string.format('VS entry, g_selp = %d %d', g('g_selp'), L.u16(L.addr('g_selp') + 2)))
      go('vs')
    end
  elseif phase == 'vs' then
    if m == 0 and not tick0 then go('fight'); tick0 = g('g_ticks') end
  elseif phase == 'fight' then
    if tick0 and g('g_ticks') ~= tick0 and tick0 ~= -1 then
      log(string.format('FIRST TICK vs+%d f_idx %d %d stage %d', n - vs0, L.u16(L.addr('f_idx')), L.u16(L.addr('f_idx') + 2), L.u16(L.addr('g_stageid'))))
      tick0 = -1
    end
    if age == 60 then L.shot('fight') end
    if age > runf then log('END'); emu.stop(0) end
  end
  if n > 9000 then log('TIMEOUT phase=' .. phase); emu.stop(1) end
end, emu.eventType.endFrame)
emu.addEventCallback(function() emu.setInput(p1, 0, 0); emu.setInput(p2, 0, 1) end, emu.eventType.inputPolled)
