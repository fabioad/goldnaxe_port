# Codigo de animacao: Game over

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [game_over_principal.asm](game_over_principal.asm): Game over: rotina principal ($01AD0 a $01B9B)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| personagem_do_ranking | $04B80 | [ranking.asm](../../16_ranking/codigo/ranking.asm) |
| espada_do_ranking | $04C00 | [ranking.asm](../../16_ranking/codigo/ranking.asm) |
| guerreiro_moribundo_c | $09D3A | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| soldado_de_elmo | $18C98 | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
