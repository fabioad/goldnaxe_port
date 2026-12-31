# Codigo de animacao: Fase 3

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
| magia_trovao_faisca | $09570 | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| magia_trovao_raio | $09656 | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| magia_trovao_descarga | $09712 | [magia_do_trovao.asm](../../../02_personagens/gilius_thunderhead/codigo/magia_do_trovao.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| cavaleiro_da_montaria | $0AF40 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| olho_ou_pedra_do_cenario | $0B098 | [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm) |
| aviso_go | $0C3D8 | [seta_go.asm](../../../06_motor/cenario/codigo/seta_go.asm) |
| tyris_flare | $10CE4 | [tyris_flare_a_pe.asm](../../../02_personagens/tyris_flare/codigo/tyris_flare_a_pe.asm) |
| gilius_thunderhead | $144C0 | [gilius_thunderhead_a_pe.asm](../../../02_personagens/gilius_thunderhead/codigo/gilius_thunderhead_a_pe.asm) |
| gilius_no_dragao_azul | $16578 | [gilius_thunderhead_montado.asm](../../../02_personagens/gilius_thunderhead/codigo/gilius_thunderhead_montado.asm) |
| frasco_ou_comida | $17E9C | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| gnomo | $18014 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| soldado_de_elmo | $18C98 | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_elmo_2 | $1A0FE | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_maca_1 | $1C8BE | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| soldado_de_maca_2 | $1DC94 | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| soldado_de_maca_3 | $1F06C | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| amazona_1 | $218CC | [amazona.asm](../../../03_inimigos/04_amazona/codigo/amazona.asm) |
| portao | $282A4 | [gigante_de_martelo.asm](../../../03_inimigos/06_gigante_de_martelo/codigo/gigante_de_martelo.asm) |
| gigante_entrada | $28346 | [gigante_de_martelo.asm](../../../03_inimigos/06_gigante_de_martelo/codigo/gigante_de_martelo.asm) |
| gigante_verde | $283BC | [gigante_de_martelo.asm](../../../03_inimigos/06_gigante_de_martelo/codigo/gigante_de_martelo.asm) |
| cavaleiro_entrada | $2A3B2 | [cavaleiro.asm](../../../03_inimigos/07_cavaleiro/codigo/cavaleiro.asm) |
| cavaleiro | $2A42A | [cavaleiro.asm](../../../03_inimigos/07_cavaleiro/codigo/cavaleiro.asm) |
| montaria_de_cauda_b | $2C2E4 | [montaria_de_cauda_e_seus_inimigos.asm](../../../04_montarias/1_montaria_de_cauda/codigo/montaria_de_cauda_e_seus_inimigos.asm) |
| dragao_azul_a | $2E516 | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |
| sopro_do_dragao_azul | $2ED02 | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |
| dragao_azul_c | $3074E | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |
| dragao_vermelho_a | $318DA | [dragao_vermelho_e_seus_inimigos.asm](../../../04_montarias/3_dragao_vermelho/codigo/dragao_vermelho_e_seus_inimigos.asm) |
| bola_de_fogo | $32178 | [dragao_vermelho_e_seus_inimigos.asm](../../../04_montarias/3_dragao_vermelho/codigo/dragao_vermelho_e_seus_inimigos.asm) |
| bola_de_fogo_impacto | $32230 | [dragao_vermelho_e_seus_inimigos.asm](../../../04_montarias/3_dragao_vermelho/codigo/dragao_vermelho_e_seus_inimigos.asm) |
| bola_de_fogo_sombra | $32252 | [dragao_vermelho_e_seus_inimigos.asm](../../../04_montarias/3_dragao_vermelho/codigo/dragao_vermelho_e_seus_inimigos.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
