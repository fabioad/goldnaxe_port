# Codigo de animacao: Mapa entre fases

O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.

## Rotinas da propria tela

- [mapa_de_transicao.asm](mapa_de_transicao.asm): Mapa entre fases: pena, tracado e narracao letra a letra ($0710A a $077B7)

## Objetos animados vistos na tela

| objeto | manipulador | codigo |
|---|---|---|
| pena_do_mapa | $0726A | [mapa_de_transicao.asm](mapa_de_transicao.asm) |
| objeto_arma | $0AEE2 | [arma_acoplada_e_sombra.asm](../../../06_motor/objetos/codigo/arma_acoplada_e_sombra.asm) |
| rainha_solta_c | $0B766 | [cena_do_rei_e_death_adder.asm](../../12_fase5/codigo/cena_do_rei_e_death_adder.asm) |
| rei_solto | $0B7CA | [cena_do_rei_e_death_adder.asm](../../12_fase5/codigo/cena_do_rei_e_death_adder.asm) |
| corrente_c | $0B87A | [cena_do_rei_e_death_adder.asm](../../12_fase5/codigo/cena_do_rei_e_death_adder.asm) |
| corrente_d | $0B8FE | [cena_do_rei_e_death_adder.asm](../../12_fase5/codigo/cena_do_rei_e_death_adder.asm) |
| ax_battler | $0D3FE | [ax_battler_a_pe.asm](../../../02_personagens/ax_battler/codigo/ax_battler_a_pe.asm) |
| tyris_flare | $10CE4 | [tyris_flare_a_pe.asm](../../../02_personagens/tyris_flare/codigo/tyris_flare_a_pe.asm) |
| gilius_thunderhead | $144C0 | [gilius_thunderhead_a_pe.asm](../../../02_personagens/gilius_thunderhead/codigo/gilius_thunderhead_a_pe.asm) |
| fogueira | $17BE6 | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| frasco_ou_comida | $17E9C | [gnomos_fogueira_e_itens.asm](../../../03_inimigos/01_gnomos/codigo/gnomos_fogueira_e_itens.asm) |
| soldado_de_elmo_2 | $1A0FE | [soldado_de_elmo.asm](../../../03_inimigos/02_soldado_de_elmo/codigo/soldado_de_elmo.asm) |
| death_adder | $34E56 | [death_adder.asm](../../../03_inimigos/08_death_adder/codigo/death_adder.asm) |

## Base comum

- [interpretadores de script](../../../06_motor/interpretadores/codigo/interpretadores_de_animacao.asm)
- [desenho dos sprites](../../../06_motor/objetos/codigo/desenho_dos_sprites.asm)
- [transicao em janela](../../../06_motor/transicoes/codigo/transicao_janela.asm)
