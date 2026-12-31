# Codigo de animacao: Modo de teste

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [modo_de_teste.asm](modo_de_teste.asm): Modo de teste e ajustes (servico) ($05978 a $06A57)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| letra_do_titulo_d | $05728 | [titulo_animacao.asm](../../01_titulo/codigo/titulo_animacao.asm) |
| sombra_do_titulo | $05794 | [titulo_animacao.asm](../../01_titulo/codigo/titulo_animacao.asm) |
| sangue_do_titulo | $0580C | [titulo_animacao.asm](../../01_titulo/codigo/titulo_animacao.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
