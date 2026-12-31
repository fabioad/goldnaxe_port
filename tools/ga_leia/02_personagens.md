# Personagens selecionáveis

Para cada um: `animacoes/` (a pé, montado e magia), `codigo/` (as mesmas três partes em `.asm` e `.c`) e
`magia_em_execucao/` (GIFs gravados no MAME, um por nível).

| Personagem | A pé | Tabela de estados | Montado | Magia |
|---|---|---|---|---|
| Ax Battler | `ax_battler_a_pe` | `$DEF6`, 33 entradas | `ax_battler_montado` | `magia_da_terra`, níveis 1 a 6 |
| Tyris Flare | `tyris_flare_a_pe` | `$117FA`, 33 entradas | `tyris_flare_montada` | `magia_do_fogo`, níveis 1 a 9 |
| Gilius Thunderhead | `gilius_thunderhead_a_pe` | `$14FB8`, 33 entradas | `gilius_thunderhead_montado` | `magia_do_trovao`, níveis 1 a 4 |

Os três usam a mesma máquina de estados, com scripts próprios. Montado, cada um tem três tabelas de 32 estados: uma por
montaria.

O nível da magia fica em `$FFE030`. Alguns níveis chamam a mesma rotina e mudam só a quantidade de efeitos: 1 e 2, 3 e 4
no Ax; 1 a 4 na Tyris; 2 e 3 no Gilius. A magia da Tyris reaproveita rotinas da magia do Ax, e as pedras do Ax ficam no
arquivo `magia_do_fogo.asm`.
