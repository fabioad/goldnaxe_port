-- Grava todos os efeitos sonoros de Golden Axe, um por vez, para estudo do driver de som.
--
-- Uso: GA_OUT=dir mame goldnaxe ... -wavwrite dir/tudo.wav -autoboot_script ga_sons.lua
--
-- O 68000 e' preso em um laco "bra *" gravado na RAM de trabalho, com as interrupcoes mascaradas,
-- para que o jogo nao mande nenhum som. Os comandos vao direto para o latch ($FE0007), que e' o que
-- a rotina $3674 faz. O Z80 continua rodando o driver original.
--
-- Grava sons.tsv: comando, instante de inicio (s), instante de fim (s)

local OUT = os.getenv("GA_OUT")
local m = manager.machine
local cpu = m.devices[":maincpu"]
local mem = cpu.spaces["program"]
local f = assert(io.open(OUT .. "/sons.tsv", "w"))

local lista = {}
for c = 0x41, 0x54 do lista[#lista + 1] = { c, 4.5 } end   -- amostras uPD7759
for c = 0x81, 0x99 do lista[#lista + 1] = { c, 4.0 } end   -- percussao e efeitos FM
for c = 0x9c, 0xaa do lista[#lista + 1] = { c, 6.0 } end
for c = 0xb0, 0xbf do lista[#lista + 1] = { c, 9.0 } end

local n, i, prox, ini = 0, 0, nil, nil
local LACO = 0xffbf00 + 0x4000 - 0x100   -- $FFFE00, longe da pilha e dos objetos

emu.register_frame_done(function()
  n = n + 1
  if n < 200 then return end
  if n == 200 then
    mem:write_u16(LACO, 0x60fe)
    cpu.state["SR"].value = 0x2700
    cpu.state["PC"].value = LACO
    mem:write_u8(0xfe0007, 0)
    prox = m.time:as_double() + 0.5
    return
  end
  local t = m.time:as_double()
  if t < prox then return end
  if ini then f:write(string.format("%02x\t%.6f\t%.6f\n", lista[i][1], ini, t)); f:flush(); ini = nil
    -- comando 0: silencia todos os canais e a amostra antes do proximo
    mem:write_u8(0xfe0007, 0); prox = t + 0.25; return
  end
  i = i + 1
  if not lista[i] then f:close(); print("fim", n, string.format("PC=%x", cpu.state["PC"].value)); m:exit(); return end
  mem:write_u8(0xfe0007, lista[i][1])
  ini = t; prox = t + lista[i][2]
end, "ga_sons")
