# Codigo de animacao: Fase 1

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [fase_laco_principal.asm](../../fases_comum/codigo/fase_laco_principal.asm): Fase: preparacao e laco principal ($00F56 a $01805)
- [fase_encerramento.asm](../../fases_comum/codigo/fase_encerramento.asm): Fase: encerramento e passagem para mapa e bonus ($01806 a $018A9)
- [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm): Decoracao animada: olhos, penas, nuvens e mar ($0B098 a $0B64F)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| carrossel_personagem | $02490 | [selecao_objetos.asm](../../07_selecao/codigo/selecao_objetos.asm) |
| frasco_da_magia | $078C2 | [magia_comum.asm](../../../06_motor/magias/codigo/magia_comum.asm) |
| magia_terra_explosao | $07F7A | [magia_da_terra.asm](../../../02_personagens/ax_battler/codigo/magia_da_terra.asm) |
| magia_terra_nuvem_branca | $07FA0 | [magia_da_terra.asm](../../../02_personagens/ax_battler/codigo/magia_da_terra.asm) |
| magia_terra_nuvem_amarela | $08060 | [magia_da_terra.asm](../../../02_personagens/ax_battler/codigo/magia_da_terra.asm) |
| magia_fogo_chama_a | $0871E | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_chama_b | $08750 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_chama_c | $0877E | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_chama_d | $087A2 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_coluna | $08834 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_labareda | $0888A | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_fumaca_a | $088DA | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_fumaca_b | $08932 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_cupula_de_lava | $08A28 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_fumaca_da_cupula | $08AB2 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_terra_pedra_a | $08C04 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_terra_pedra_b | $08C16 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_parede_de_chamas | $08CCE | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_dragao_mandibula | $08E7A | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_dragao_cabeca | $08EF6 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_dragao_sopro | $08F1C | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_trovao_faisca | $09570 | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| magia_trovao_raio | $09656 | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| magia_trovao_descarga | $09712 | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| magia_trovao_raio_longo | $0972C | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| magia_trovao_poeira | $097F6 | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| aldeao_sentado | $09ADC | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| aldeao_correndo | $09B58 | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| guerreiro_moribundo_a | $09C60 | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| guerreiro_moribundo_b | $09CA2 | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| guerreiro_moribundo_c | $09D3A | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| soldado_agressor_a | $09F1C | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| soldado_agressor_b | $09F54 | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| soldado_agressor_c | $09FBA | [figurantes.asm](../../../03_inimigos/00_figurantes/codigo/figurantes.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| cavaleiro_da_montaria | $0AF40 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| aviso_go | $0C3D8 | [seta_go.asm](../../../06_motor/cenario/codigo/seta_go.asm) |
| ax_battler | $0D3FE | [ax_battler_a_pe.asm](../../../02_personagens/ax_battler/codigo/ax_battler_a_pe.asm) |
| tyris_flare | $10CE4 | [tyris_flare_a_pe.asm](../../../02_personagens/tyris_flare/codigo/tyris_flare_a_pe.asm) |
| gilius_thunderhead | $144C0 | [gilius_thunderhead_a_pe.asm](../../../02_personagens/gilius_thunderhead/codigo/gilius_thunderhead_a_pe.asm) |
| frasco_ou_comida | $17E9C | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| gnomo | $18014 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| soldado_de_elmo_de_costas | $18BFC | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_elmo | $18C98 | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_maca_1 | $1C8BE | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| soldado_de_maca_2 | $1DC94 | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| amazona_1 | $218CC | [amazona.asm](../../../03_inimigos/04_amazona/codigo/amazona.asm) |
| gigante_verde | $283BC | [gigante_de_martelo.asm](../../../03_inimigos/06_gigante_de_martelo/codigo/gigante_de_martelo.asm) |
| montaria_de_cauda_a | $2B22E | [montaria_de_cauda_e_seus_inimigos.asm](../../../04_montarias/1_montaria_de_cauda/codigo/montaria_de_cauda_e_seus_inimigos.asm) |
| montaria_de_cauda_b | $2C2E4 | [montaria_de_cauda_e_seus_inimigos.asm](../../../04_montarias/1_montaria_de_cauda/codigo/montaria_de_cauda_e_seus_inimigos.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
