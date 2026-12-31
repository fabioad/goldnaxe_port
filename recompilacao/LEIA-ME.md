# Compilar Golden Axe a partir do fonte

    ./compila.sh          monta tudo e compara com a ROM original
    ./compila.sh jogar    monta e abre no MAME

O resultado é `saida/goldnaxe.zip`. Sem nenhuma alteração no fonte, as três ROMs de programa saem idênticas às originais.

## Dá para compilar com a pasta `lib`?

Não. `lib` tem a PVSnesLib e o devkitsnes, feitos para o Super Nintendo:

| | Pasta `lib` | Golden Axe (System 16B) |
|---|---|---|
| CPU principal | 65816 (`816-tcc`, `wla-65816`) | Motorola 68000 |
| CPU de som | SPC700 (`wla-spc700`) | Zilog Z80 |
| Vídeo e som | PPU e S-DSP do SNES | chips de tiles e sprites da Sega, YM2151 e uPD7759 |

Um montador só conhece as instruções da sua CPU. O `wla-65816` para na primeira instrução típica do 68000:

    t.asm:19: ERROR: Cannot process "bset.b". Syntax error?

Levar o jogo para o SNES com a PVSnesLib seria um **port**: reescrever o programa e refazer gráficos e som. Não é
compilar este código.

Esse port existe e está em `../port_snes`: o programa do 68000 é traduzido para o 65816 do SA-1, e gráficos e som são
convertidos. Ele usa os montadores da pasta `lib`.

## O que é usado

- 68000: GNU `as` e `ld` para m68k (sintaxe Motorola, opção `--mri`).
- Z80: `z80asm`.

Os dois estão em `ferramentas/` (Linux x86-64), tirados dos pacotes do Ubuntu. Em outra máquina:
`sudo apt install binutils-m68k-linux-gnu z80asm`.

## O que é compilado e o que é copiado

| Parte | Origem |
|---|---|
| Programa do 68000 (`epr-12545.ic2`, `epr-12544.ic1`) | montado de `fonte/68000/principal.s` |
| Programa de som do Z80 (`epr-12390.ic8`) | montado de `fonte/z80/driver_de_som.s` |
| Tiles, sprites, vozes e microcontrolador i8751 | copiados de `../game/goldnaxe.zip` |

Os blocos grandes de dados do 68000 (mapas, tabelas) entram como binários, em `fonte/68000/dados/`.

O fonte é assembly obtido por desmontagem, não o original da Sega. O pseudo-C em `extraido/` não compila.
Em 35 das 38.831 instruções o montador escolheria outra codificação; elas estão como `dc.w`, com a instrução no comentário.

## Exercício sugerido

1. Procure `INSERT COIN` em `fonte/68000`.
2. Troque por outro texto **com o mesmo número de letras** (11), por exemplo `BOTE FICHA ` com um espaço no fim.
3. Rode `./compila.sh jogar` e veja a tela de título.

Mantenha o tamanho do que alterar. O programa ocupa os 512 KB inteiros, e alguns ponteiros dentro dos blocos de dados
ainda são números fixos: inserir ou remover bytes desloca o resto e tende a quebrar o jogo.

`../tools/ga_recompila.py` gera a pasta `fonte/` de novo e **apaga as suas alterações**.
