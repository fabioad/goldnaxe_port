# Codigo de animacao: Letreiro de luzes (escondido)

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [letreiro_luzes.asm](letreiro_luzes.asm): Letreiro de luzes feito de sprites com zoom ($007E2 a $00941)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| luz_do_letreiro | $008DA | [letreiro_luzes.asm](letreiro_luzes.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
