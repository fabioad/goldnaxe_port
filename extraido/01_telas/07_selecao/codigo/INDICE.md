# Codigo de animacao: Selecao de personagem

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [selecao_principal.asm](selecao_principal.asm): Selecao de personagem: rotina principal e contagem ($00CEA a $00F55)
- [selecao_objetos.asm](selecao_objetos.asm): Selecao de personagem: carrossel, placas e espadas ($020FC a $028D7)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| carrossel_personagem | $02490 | [selecao_objetos.asm](selecao_objetos.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
