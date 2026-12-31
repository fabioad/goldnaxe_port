# Codigo de animacao: Fase 2

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [fase_laco_principal.asm](../../fases_comum/codigo/fase_laco_principal.asm): Fase: preparacao e laco principal ($00F56 a $01805)
- [fase_encerramento.asm](../../fases_comum/codigo/fase_encerramento.asm): Fase: encerramento e passagem para mapa e bonus ($01806 a $018A9)
- [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm): Decoracao animada: olhos, penas, nuvens e mar ($0B098 a $0B64F)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| carrossel_personagem | $02490 | [selecao_objetos.asm](../../07_selecao/codigo/selecao_objetos.asm) |
| pena_do_mapa | $0726A | [mapa_de_transicao.asm](../../14_mapa/codigo/mapa_de_transicao.asm) |
| frasco_da_magia | $078C2 | [magia_comum.asm](../../../06_motor/magias/codigo/magia_comum.asm) |
| magia_fogo_chama_a | $0871E | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_chama_b | $08750 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_chama_c | $0877E | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_chama_d | $087A2 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_labareda | $0888A | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| aldeao_sentado | $09ADC | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| aldeao_correndo | $09B58 | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| cavaleiro_da_montaria | $0AF40 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| mar | $0B32E | [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm) |
| aviso_go | $0C3D8 | [seta_go.asm](../../../06_motor/cenario/codigo/seta_go.asm) |
| ax_battler | $0D3FE | [ax_battler_a_pe.asm](../../../02_personagens/ax_battler/codigo/ax_battler_a_pe.asm) |
| ax_battler_no_dragao_azul | $0F51E | [ax_battler_montado.asm](../../../02_personagens/ax_battler/codigo/ax_battler_montado.asm) |
| tyris_flare | $10CE4 | [tyris_flare_a_pe.asm](../../../02_personagens/tyris_flare/codigo/tyris_flare_a_pe.asm) |
| frasco_ou_comida | $17E9C | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| gnomo | $18014 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| soldado_de_elmo_de_costas | $18BFC | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_elmo | $18C98 | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_elmo_2 | $1A0FE | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_maca_3 | $1F06C | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| amazona_1 | $218CC | [amazona.asm](../../../03_inimigos/04_amazona/codigo/amazona.asm) |
| amazona_2 | $22A1E | [amazona.asm](../../../03_inimigos/04_amazona/codigo/amazona.asm) |
| esqueleto_2 | $2546C | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| dragao_azul_a | $2E516 | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |
| sopro_do_dragao_azul | $2ED02 | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |
| dragao_azul_b | $2F678 | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
