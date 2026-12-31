-- Captura dinamica de todas as telas de Golden Axe (goldnaxe, System 16B) para estudo.
--
-- Variaveis de ambiente:
--   GA_OUT     diretorio de saida (precisa existir)
--   GA_MODE    "attract" (so assiste), "play" (bot joga), "gameover" (deixa o jogador morrer) ou
--              "pc:XXXX:nome" (forca o 68000 a entrar na rotina de tela $XXXX, para telas que esta
--              versao do jogo nao mostra sozinha)
--              "magia" (lanca a magia em cada nivel, de 1 a GA_NIVEIS, e grava magia_<nivel>_<quadro>.png)
--   GA_CHAR    0, 1 ou 2: personagem escolhido no modo play
--   GA_FASE    0 a 4: fase em que o modo play comeca (escreve $FFED4A durante a selecao)
--   GA_FRAMES  limite de quadros
--
-- Grava:
--   <tag>_{paletteram,textram,tileram,sprites}.bin + <tag>.png   estado de video
--   estados.tsv   um registro por estado: tag, quadro, tela, fase, bonus, camera x/y
--   objetos.tsv   (tela, fase, handler, script, paleta, quadro de sprite) -> contagem
--   telas.tsv     sequencia de telas visitadas
--
-- A tela atual e' reconhecida pela pilha: o programa principal sempre espera o VBlank dentro de $3C90,
-- entao o endereco de retorno mais externo diz qual rotina de tela esta em execucao.

local OUT = os.getenv("GA_OUT")
local MODE = os.getenv("GA_MODE") or "attract"
local CHAR = tonumber(os.getenv("GA_CHAR") or "0")
local FASE = tonumber(os.getenv("GA_FASE") or "0")   -- fase inicial no modo play (0-4)
local LIMIT = tonumber(os.getenv("GA_FRAMES") or "20000")

local m = manager.machine
local scr = m.screens[":screen"]
local mem = m.devices[":maincpu"].spaces["program"]
local P1 = m.ioport.ports[":P1"].fields
local SVC = m.ioport.ports[":SERVICE"].fields

-- faixas de endereco das rotinas de cada tela
local FAIXAS = {
  { 0x037022, 0x0370b8, "logo_sega" }, { 0x000710, 0x000754, "titulo" }, { 0x000764, 0x000798, "propaganda" },
  { 0x0007e2, 0x000868, "letreiro_luzes" }, { 0x036306, 0x0364ee, "biografia" },
  { 0x0370b8, 0x03724e, "abertura" }, { 0x005978, 0x006484, "teste" }, { 0x000cea, 0x000eaa, "selecao" }, { 0x000f56, 0x0019ac, "fase" }, { 0x001ad0, 0x001b18, "fase" },
}
-- chamadas a partir de dentro da rotina de fase
local INTERNAS = {
  { 0x00710a, 0x007448, "mapa" }, { 0x03652e, 0x036b16, "final" }, { 0x00484a, 0x004b08, "ranking" },
  { 0x001ad0, 0x001b18, "game_over" },
}
local CPU = m.devices[":maincpu"].state

local n, tela, desde = 0, "boot", 0

local function u8(a) return mem:read_u8(a) end
local function u16(a) return mem:read_u16(a) end
local function u32(a) return mem:read_u32(a) end
local function s16(a) local v = u16(a); return v >= 0x8000 and v - 0x10000 or v end

local function acha(tab, v)
  for _, f in ipairs(tab) do if v >= f[1] and v < f[2] then return f[3] end end
end
local function detecta()
  local sp = CPU["SP"].value & 0xffffff
  if sp < 0xfffc80 or sp > 0xffff00 then return nil end
  local ext, int
  for a = 0xffff00 - 4, sp, -2 do
    local v = u32(a)
    if v < 0x40000 then
      if not ext then ext = acha(FAIXAS, v) end
      int = acha(INTERNAS, v) or int
    end
  end
  if ext == "fase" and int then return int end
  if ext == "fase" and u8(0xffec26) & 1 == 1 then return "demo" end
  return ext
end

local REGIOES = {
  paletteram = { 0x140000, 0x1000 }, textram = { 0x110000, 0x1000 },
  tileram = { 0x100000, 0x10000 }, sprites = { 0x200000, 0x800 },
}
local fe = assert(io.open(OUT .. "/estados.tsv", "w"))
local ft = assert(io.open(OUT .. "/telas.tsv", "w"))
local nd = 0

local function dump()
  nd = nd + 1
  local fase, bonus = u8(0xffed4a), u8(0xffecc0)
  local tag = string.format("%05d_%s_%d", n, tela, fase)
  for nome, r in pairs(REGIOES) do
    local f = assert(io.open(OUT .. "/" .. tag .. "_" .. nome .. ".bin", "wb"))
    local b = {}
    for a = r[1], r[1] + r[2] - 2, 2 do b[#b + 1] = string.pack(">I2", u16(a)) end
    f:write(table.concat(b)); f:close()
  end
  scr:snapshot(OUT .. "/" .. tag .. ".png")
  fe:write(string.format("%s\t%d\t%s\t%d\t%d\t%04x\t%04x\n", tag, n, tela, fase, bonus, u16(0xffed32), u16(0xffed36)))
  fe:flush()
end

local obj = {}
local function observa()
  local fase = u8(0xffed4a)
  local bonus = u8(0xffecc0)
  for i = 0, 79 do
    local a = i < 64 and 0xffc000 + i * 0x80 or 0xffe100 + (i - 64) * 0x40
    if u8(a) & 0x88 == 0x88 then   -- ativo e desenhado neste quadro
      local k = string.format("%s\t%d\t%d\t%06x\t%06x\t%02x\t%d\t%d", tela, fase, bonus,
        u32(a + 2) & 0xffffff, u32(a + 0x28) & 0xffffff, u8(a + 0xb), u16(a + 6), i < 64 and 0 or 1)
      obj[k] = (obj[k] or 0) + 1
    end
  end
end

local function salva()
  local f = assert(io.open(OUT .. "/objetos.tsv", "w"))
  for k, c in pairs(obj) do f:write(k, "\t", c, "\n") end
  f:close()
end

local function set(f, on) f:set_value(on and 1 or 0) end
local BTN = { U = "P1 Up", D = "P1 Down", L = "P1 Left", R = "P1 Right", A = "P1 Button 1", B = "P1 Button 2", C = "P1 Button 3" }
local function press(t) for k, nome in pairs(BTN) do set(P1[nome], t[k]) end end

math.randomseed(1234 + CHAR)
local onda, ultx, parado = 0, 0, 0
local NIVEIS, nivel, ini, esp, fimm, FIM = tonumber(os.getenv("GA_NIVEIS") or "0"), 1, nil, 0, nil, false

local PCF, PCN = MODE:match("^pc:(%x+):(.+)$")
local function bot()
  local t = n - desde
  if tela == "boot" or tela == "logo_sega" or tela == "titulo" or tela:sub(1, 9) == "biografia" or tela == "abertura" or tela == "demo" then
    set(SVC["Coin 1"], n > 400 and n % 40 < 4 and (MODE == "play" or MODE == "magia" or u8(0xffec00) == 0))
    set(SVC["1 Player Start"], n > 480 and n % 60 < 4)
    press({})
    return
  end
  set(SVC["Coin 1"], false); set(SVC["1 Player Start"], false)
  if tela == "selecao" then
    if FASE > 0 then mem:write_u8(0xffed4a, FASE) end
    -- espera a tela ser vista, gira ate o personagem desejado e confirma
    press({ R = t > 90 and t % 60 < 5 and u8(0xffc022) ~= CHAR, A = t > 360 and t % 30 < 5 and u8(0xffc022) == CHAR })
    return
  end
  if tela ~= "fase" then press({}); return end

  if MODE == "gameover" then   -- um ponto de energia e nenhuma vida extra
    if u8(0xffc070) > 1 then mem:write_u8(0xffc070, 1) end
    if u8(0xffe018) > 1 then mem:write_u8(0xffe018, 1) end
    press({ R = t < 400 }); return
  end
  if MODE == "magia" then     -- lanca a magia em cada nivel, de 1 a GA_NIVEIS, e fotografa a execucao
    mem:write_u8(0xffc070, 0x50); mem:write_u8(0xffe018, 5)
    if t < 620 then press({}); return end                         -- espera o dialogo da abertura
    -- o nivel em $FFE030 e' zerado pelo jogo quando a magia acaba
    if not ini then
      if t - esp > 40 then mem:write_u8(0xffe030, nivel); ini, fimm = t, nil end
      press({}); return
    end
    local d = t - ini
    press({ C = d % 40 >= 2 and d % 40 < 7 and d < 120 })
    if d % 3 == 0 then scr:snapshot(string.format("%s/magia_%d_%04d.png", OUT, nivel, d)) end
    if not fimm and u8(0xffe030) ~= nivel then fimm = d end
    if d > 1200 or (fimm and d > fimm + 40) then
      print("magia", nivel, "quadros", fimm); ini, esp, nivel = nil, t, nivel + 1
      if nivel > NIVEIS then FIM = true end
    end
    return
  end
  -- vida, vidas e magia cheias: o objetivo e percorrer o jogo, nao ganhar limpo
  mem:write_u8(0xffc070, 0x50); mem:write_u8(0xffe018, 5)
  local px, pz = u16(0xffc010), u16(0xffc014)
  local alvo, best = nil, 1e9
  for i = 8, 38, 2 do
    local a = 0xffc000 + i * 0x80
    if u8(a) >= 0x80 and u8(a + 0x70) > 0 then
      local d = math.abs(u16(a + 0x10) - px) + math.abs(u16(a + 0x14) - pz)
      if d < best then alvo, best = a, d end
    end
  end
  onda = alvo and onda + 1 or 0
  if math.abs(px - ultx) > 24 then ultx, parado = px, 0 else parado = parado + 1 end

  local c = {}
  if alvo and u8(0xffecc0) == 0 then
    if onda > 360 then mem:write_u8(alvo + 0x70, 1) end          -- 6 s: enfraquece
    local dx, dz = u16(alvo + 0x10) - px, u16(alvo + 0x14) - pz
    if math.abs(dz) > 4 then c[dz > 0 and "D" or "U"] = true end -- z cresce para a frente
    if math.abs(dx) > 40 then c[dx > 0 and "R" or "L"] = true
    elseif n % 24 < 3 then c[dx > 0 and "R" or "L"] = true end
    c.A = n % 10 < 4 and math.abs(dx) < 60
    c.B = n % 97 < 4
    if onda % 700 == 500 then mem:write_u8(0xffe030, math.random(1, 6)) end
    c.C = onda % 700 > 500 and onda % 700 < 506
  else
    c.R = true
    if parado > 60 then c[(n // 90) % 2 == 0 and "U" or "D"] = true; c.B = n % 40 < 5; c.A = n % 11 < 4 end
    if u8(0xffecc0) ~= 0 then c.R = (n // 50) % 2 == 0; c.L = not c.R; c.A = n % 10 < 4 end
  end
  if parado > 900 and alvo then mem:write_u8(alvo + 0x70, 1); c = { C = n % 60 < 5, R = true }; mem:write_u8(0xffe030, 6) end
  press(c)
end

local ultcam, ultbonus, ultfase = 0, 0, -1
emu.register_frame_done(function()
  n = n + 1
  local nova = detecta()
  if PCF and n < 603 then nova = nil end
  local fase = u8(0xffed4a)
  if nova and (nova ~= tela or (nova == "fase" and fase ~= ultfase)) then
    tela, desde, ultcam, ultfase = nova, n, 0, fase
    ft:write(string.format("%d\t%s\t%d\n", n, tela, fase)); ft:flush()
  end
  observa()
  if MODE == "play" or MODE == "gameover" or MODE == "magia" then bot() end
  if PCF and n == 600 then
    -- pequeno programa na RAM: repete a inicializacao de $0684-$06AC e salta para a rotina pedida
    local a = 0xfffe00
    for _, r in ipairs({ 0x3962, 0x399e, 0x39b2, 0x3c64, 0x3f48, 0x1c4c, 0x39e4, 0x3a0a }) do
      mem:write_u16(a, 0x4eb9); mem:write_u32(a + 2, r); a = a + 6
    end
    mem:write_u16(a, 0x4ef9); mem:write_u32(a + 2, tonumber(PCF, 16))
    mem:write_u8(0xffec95, 1)
    CPU["SP"].value = 0xffffff00; CPU["SR"].value = 0x2300; CPU["PC"].value = 0xfffffe00
  end
  local t = n - desde
  local passo = (tela == "fase" or tela == "demo") and 480 or 60
  local cam = u16(0xffed32)
  local bonus = u8(0xffecc0)
  if t % passo == passo - 1 or (tela == "fase" and cam > ultcam + 0x90 and t > 60) or (bonus ~= ultbonus and t > 60) then
    dump(); ultcam = cam; ultbonus = bonus
  end
  if n % 2000 == 0 then
    salva()
    print(string.format("n=%d tela=%s fase=%d bonus=%d cam=%04x px=%04x ed5a=%d dumps=%d", n, tela, u8(0xffed4a), bonus, cam, u16(0xffc010), s16(0xffed5a), nd))
  end
  if n >= LIMIT or FIM or (MODE == "play" and tela == "fase" and fase > FASE and t > 60) or (MODE == "play" and tela == "ranking" and t > 900) then salva(); fe:close(); ft:close(); m:exit() end
end, "ga")
