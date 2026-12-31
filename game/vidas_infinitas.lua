-- Vidas infinitas para Golden Axe (MAME).
-- Regrava o contador de vidas do jogador 1 a cada quadro. O endereco e o mesmo
-- usado pelas ferramentas de estudo do projeto: workram 0x2018 (CPU 0xFFE018).
-- Carregado por jogar.sh via -autoboot_script; nao altera o ZIP da ROM.
local LIVES_ADDR = 0x2018
local LIVES = 5

local wram = manager.machine.memory.shares[":workram"]

emu.register_frame_done(function()
  wram:write_u8(LIVES_ADDR, LIVES)
end)
