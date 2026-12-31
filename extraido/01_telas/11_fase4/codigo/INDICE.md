# Codigo de animacao: Fase 4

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
| magia_terra_explosao | $07F7A | [magia_da_terra.asm](../../../02_personagens/ax_battler/codigo/magia_da_terra.asm) |
| magia_terra_nuvem_branca | $07FA0 | [magia_da_terra.asm](../../../02_personagens/ax_battler/codigo/magia_da_terra.asm) |
| magia_terra_nuvem_amarela | $08060 | [magia_da_terra.asm](../../../02_personagens/ax_battler/codigo/magia_da_terra.asm) |
| magia_terra_pedra_a | $08C04 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_terra_pedra_b | $08C16 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| olho_ou_pedra_do_cenario | $0B098 | [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm) |
| pena_caindo | $0B258 | [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm) |
| nuvem_rosa | $0B284 | [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm) |
| aviso_go | $0C3D8 | [seta_go.asm](../../../06_motor/cenario/codigo/seta_go.asm) |
| ax_battler | $0D3FE | [ax_battler_a_pe.asm](../../../02_personagens/ax_battler/codigo/ax_battler_a_pe.asm) |
| gilius_thunderhead | $144C0 | [gilius_thunderhead_a_pe.asm](../../../02_personagens/gilius_thunderhead/codigo/gilius_thunderhead_a_pe.asm) |
| frasco_ou_comida | $17E9C | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| gnomo | $18014 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| soldado_de_elmo_2 | $1A0FE | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_elmo_3 | $1B4B6 | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_maca_3 | $1F06C | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| soldado_de_maca_4 | $20476 | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| buraco_do_esqueleto | $23B78 | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| esqueleto_saindo_do_chao | $23C46 | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| esqueleto_1 | $23CBC | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| esqueleto_de_reforco | $26B86 | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
