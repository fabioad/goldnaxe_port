# Codigo de animacao: Abertura (nao aparece sozinha nesta versao)

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [abertura_entrada.asm](abertura_entrada.asm): Entradas da tabela de atracao para a abertura e o aviso do FBI ($00754 a $00763)
- [abertura_principal.asm](abertura_principal.asm): Abertura: decapitacao do soldado ($370B8 a $37D35)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| ax_battler | $0D3FE | [ax_battler_a_pe.asm](../../../02_personagens/ax_battler/codigo/ax_battler_a_pe.asm) |
| soldado_da_abertura | $372F4 | [abertura_principal.asm](abertura_principal.asm) |
| cabeca_cortada | $3788A | [abertura_principal.asm](abertura_principal.asm) |
| sangue_da_abertura | $3796E | [abertura_principal.asm](abertura_principal.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
