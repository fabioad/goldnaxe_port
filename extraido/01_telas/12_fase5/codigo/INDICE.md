# Codigo de animacao: Fase 5

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm): Fase 5: rei e rainha presos e entrada de Death Adder ($0B650 a $0BD2D)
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
| magia_fogo_fumaca_a | $088DA | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| magia_fogo_fumaca_b | $08932 | [magia_do_fogo.asm](../../../02_personagens/tyris_flare/codigo/magia_do_fogo.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| cavaleiro_da_montaria | $0AF40 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| olho_ou_pedra_do_cenario | $0B098 | [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm) |
| rainha_presa | $0B650 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| rei_preso | $0B65A | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| rainha_solta_a | $0B6D4 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| rainha_solta_b | $0B720 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| rainha_solta_c | $0B766 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| rei_solto | $0B7CA | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| corrente_a | $0B800 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| corrente_b | $0B830 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| corrente_c | $0B87A | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| corrente_d | $0B8FE | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| serpente | $0B9AE | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| pilha_de_corpos_a | $0BA10 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| pilha_de_corpos_b | $0BAB2 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| pilha_de_corpos_serpentes | $0BAC2 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| pilha_de_corpos_pedacos | $0BAD4 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| death_adder_surgindo_a | $0BB28 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| death_adder_surgindo_b | $0BB90 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| death_adder_surgindo_c | $0BC02 | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| death_adder_surgindo_d | $0BC6E | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| machado_de_death_adder | $0BCCA | [cena_do_rei_e_death_adder.asm](cena_do_rei_e_death_adder.asm) |
| aviso_go | $0C3D8 | [seta_go.asm](../../../06_motor/cenario/codigo/seta_go.asm) |
| ax_battler | $0D3FE | [ax_battler_a_pe.asm](../../../02_personagens/ax_battler/codigo/ax_battler_a_pe.asm) |
| tyris_flare | $10CE4 | [tyris_flare_a_pe.asm](../../../02_personagens/tyris_flare/codigo/tyris_flare_a_pe.asm) |
| frasco_ou_comida | $17E9C | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| gnomo | $18014 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| soldado_de_elmo_2 | $1A0FE | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_maca_3 | $1F06C | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| amazona_2 | $22A1E | [amazona.asm](../../../03_inimigos/04_amazona/codigo/amazona.asm) |
| buraco_do_esqueleto | $23B78 | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| esqueleto_saindo_2 | $253F6 | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| esqueleto_2 | $2546C | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| gigante_vermelho | $293B2 | [gigante_de_martelo.asm](../../../03_inimigos/06_gigante_de_martelo/codigo/gigante_de_martelo.asm) |
| cavaleiro | $2A42A | [cavaleiro.asm](../../../03_inimigos/07_cavaleiro/codigo/cavaleiro.asm) |
| dragao_azul_b | $2F678 | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |
| death_adder | $34E56 | [death_adder.asm](../../../03_inimigos/08_death_adder/codigo/death_adder.asm) |
| death_adder_magia_a | $3542E | [death_adder.asm](../../../03_inimigos/08_death_adder/codigo/death_adder.asm) |
| death_adder_magia_b | $35512 | [death_adder.asm](../../../03_inimigos/08_death_adder/codigo/death_adder.asm) |
| death_adder_magia_c | $3569A | [death_adder.asm](../../../03_inimigos/08_death_adder/codigo/death_adder.asm) |
| machado_lancado | $35924 | [death_adder.asm](../../../03_inimigos/08_death_adder/codigo/death_adder.asm) |
| magia_no_chao | $35AC0 | [death_adder.asm](../../../03_inimigos/08_death_adder/codigo/death_adder.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
