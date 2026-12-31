# Codigo de animacao: Titulo

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [titulo_principal.asm](titulo_principal.asm): Titulo: rotina principal ($00710 a $00753)
- [titulo_animacao.asm](titulo_animacao.asm): Titulo: letras que voam, espada e sangue ($053D8 a $05977)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| letra_do_titulo_a | $055FA | [titulo_animacao.asm](titulo_animacao.asm) |
| letra_do_titulo_b | $05658 | [titulo_animacao.asm](titulo_animacao.asm) |
| letra_do_titulo_c | $056D4 | [titulo_animacao.asm](titulo_animacao.asm) |
| letra_do_titulo_d | $05728 | [titulo_animacao.asm](titulo_animacao.asm) |
| sombra_do_titulo | $05794 | [titulo_animacao.asm](titulo_animacao.asm) |
| sangue_do_titulo | $0580C | [titulo_animacao.asm](titulo_animacao.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
