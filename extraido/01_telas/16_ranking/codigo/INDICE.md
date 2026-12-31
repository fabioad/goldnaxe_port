# Codigo de animacao: Ranking

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [ranking.asm](ranking.asm): Ranking: calculo da forca, letras e personagem ($0480A a $053D7)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| personagem_do_ranking | $04B80 | [ranking.asm](ranking.asm) |
| espada_do_ranking | $04C00 | [ranking.asm](ranking.asm) |
| desfile_final_b | $369DC | [final_principal.asm](../../17_final/codigo/final_principal.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
