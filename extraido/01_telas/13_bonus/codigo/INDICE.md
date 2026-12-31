# Codigo de animacao: Bonus dos gnomos

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [bonus_dos_gnomos.asm](bonus_dos_gnomos.asm): Bonus dos gnomos: acampamento a noite ($018AA a $019AB)
- [fase_laco_principal.asm](../../fases_comum/codigo/fase_laco_principal.asm): Fase: preparacao e laco principal ($00F56 a $01805)
- [fase_encerramento.asm](../../fases_comum/codigo/fase_encerramento.asm): Fase: encerramento e passagem para mapa e bonus ($01806 a $018A9)
- [decoracao_animada.asm](../../fases_comum/codigo/decoracao_animada.asm): Decoracao animada: olhos, penas, nuvens e mar ($0B098 a $0B64F)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| pena_do_mapa | $0726A | [mapa_de_transicao.asm](../../14_mapa/codigo/mapa_de_transicao.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| ax_battler | $0D3FE | [ax_battler_a_pe.asm](../../../02_personagens/ax_battler/codigo/ax_battler_a_pe.asm) |
| tyris_flare | $10CE4 | [tyris_flare_a_pe.asm](../../../02_personagens/tyris_flare/codigo/tyris_flare_a_pe.asm) |
| gilius_thunderhead | $144C0 | [gilius_thunderhead_a_pe.asm](../../../02_personagens/gilius_thunderhead/codigo/gilius_thunderhead_a_pe.asm) |
| fogueira | $17BE6 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| frasco_no_bonus | $17C50 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| frasco_ou_comida | $17E9C | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| gnomo | $18014 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| soldado_de_elmo | $18C98 | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_elmo_3 | $1B4B6 | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| soldado_de_maca_1 | $1C8BE | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| soldado_de_maca_3 | $1F06C | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| soldado_de_maca_4 | $20476 | [soldado_de_maca.asm](../../../03_inimigos/03_soldado_de_maca/codigo/soldado_de_maca.asm) |
| amazona_1 | $218CC | [amazona.asm](../../../03_inimigos/04_amazona/codigo/amazona.asm) |
| buraco_do_esqueleto | $23B78 | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| esqueleto_1 | $23CBC | [esqueleto.asm](../../../03_inimigos/05_esqueleto/codigo/esqueleto.asm) |
| gigante_verde | $283BC | [gigante_de_martelo.asm](../../../03_inimigos/06_gigante_de_martelo/codigo/gigante_de_martelo.asm) |
| cavaleiro | $2A42A | [cavaleiro.asm](../../../03_inimigos/07_cavaleiro/codigo/cavaleiro.asm) |
| montaria_de_cauda_a | $2B22E | [montaria_de_cauda_e_seus_inimigos.asm](../../../04_montarias/1_montaria_de_cauda/codigo/montaria_de_cauda_e_seus_inimigos.asm) |
| dragao_azul_b | $2F678 | [dragao_azul_e_seus_inimigos.asm](../../../04_montarias/2_dragao_azul/codigo/dragao_azul_e_seus_inimigos.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
