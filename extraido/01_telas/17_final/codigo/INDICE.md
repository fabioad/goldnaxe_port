# Codigo de animacao: Final

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [final_principal.asm](final_principal.asm): Final: fliperama, desfile de personagens e creditos ($3652E a $37021)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| pena_do_mapa | $0726A | [mapa_de_transicao.asm](../../14_mapa/codigo/mapa_de_transicao.asm) |
| fumaca_do_final | $3676A | [final_principal.asm](final_principal.asm) |
| criancas_do_final | $367EC | [final_principal.asm](final_principal.asm) |
| desfile_final_a | $3693A | [final_principal.asm](final_principal.asm) |
| desfile_final_b | $369DC | [final_principal.asm](final_principal.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
