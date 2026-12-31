# Golden Axe (Sega System 16B): material extraído para estudo

Tudo aqui sai de `game/goldnaxe.zip`. Gráficos, scripts, tabelas e código foram lidos da ROM. O MAME serviu para
associar objetos a telas, obter as paletas em uso, gravar os sons e conferir o resultado.

O jogo e seus gráficos e sons pertencem à Sega. Os nomes de inimigos, estados e rotinas são descritivos, dados nesta
análise; não são os nomes do código-fonte original.

## Por onde começar

| Quero ver | Abra |
|---|---|
| Todas as animações de um personagem em uma imagem | `02_personagens/<nome>/animacoes/<nome>_a_pe/folha_1.png` |
| As magias em movimento, nível por nível | `02_personagens/<nome>/magia_em_execucao/` |
| O cenário inteiro de uma fase | `01_telas/08_fase1/cenario/` |
| Que código anima uma tela | `01_telas/<tela>/codigo/INDICE.md` |
| Como a CPU decide atacar | `05_ia_e_posicionamento/LEIA-ME.md` |
| Onde e quando cada inimigo aparece | `05_ia_e_posicionamento/tabelas/aparicao_dos_inimigos.csv` |
| Que rotina toca cada som | `07_som/comandos.csv` |

## Diretórios

- `01_telas/`: uma pasta por tela, com `tiles`, `animacoes`, `cenario` (fases), `referencia` (fotos do MAME) e `codigo`.
- `02_personagens/`: Ax Battler, Tyris Flare e Gilius Thunderhead, a pé, montados e em magia.
- `03_inimigos/` e `04_montarias/`: o mesmo para cada inimigo e montaria.
- `05_ia_e_posicionamento/`: escolha de alvo, ataque, aparição e limites do chão.
- `06_motor/`: interpretadores de script, objetos, sprites, tiles, paletas, transições e mapa do programa.
- `07_som/`: efeitos, amostras, partituras FM, instrumentos e driver do Z80.

O código compartilhado aparece uma única vez, na pasta do dono. O `INDICE.md` de cada tela aponta para ele.
`06_motor/mapa_do_programa.csv` lista as faixas da ROM e `06_motor/simbolos.csv` lista as rotinas nomeadas.

## Como uma animação funciona

Um **script** é uma lista de passos na ROM. Cada objeto guarda o endereço do script em `+$28` e o passo atual em `+$23`.
O interpretador conta os quadros de tela e, ao fim de cada passo, troca o desenho e soma o deslocamento.

| Interpretador | Bytes por passo | Conteúdo do passo |
|---|---|---|
| `$BD66` | 12 | duração, espelhamento, dx, dy, caixa de colisão (4 bytes), número do quadro |
| `$BE34` | 8 | duração, espelhamento, dx, dy, número do quadro |
| `$BEBE` | 4 | objeto acoplado (arma, cavaleiro ou rastro), lido logo depois do script de 12 bytes |
| `$871E` e `$7F7A` | 4 e 2 | listas simples de quadros, só nas chamas e explosões das magias |

As duas primeiras formas começam com uma palavra que diz quantos passos existem. O código está em
`06_motor/interpretadores/codigo/`.

Cada personagem é uma **máquina de estados**: o byte `+$22` escolhe a rotina em uma tabela de ponteiros, e a rotina
escolhe o script. O arquivo `*_scripts_por_estado.csv` faz essa ligação. As reações a golpes e os golpes ficam em uma
segunda tabela, logo depois da primeira.

## Formato dos arquivos de animação

- `script_XXXXX.gif`: animação com a duração original (`XXXXX` é o endereço na ROM).
- `script_XXXXX.png`: os mesmos passos lado a lado.
- `scripts.csv` e `scripts.json`: durações, deslocamentos, caixas e quadros.
- `folha_N.png`: todas as tiras do módulo, com endereço e rotina.

Em `scripts.csv`, a coluna `visto_em_execucao` diz se a paleta foi confirmada no MAME. Sem `sim`, a paleta foi
deduzida do inicializador do objeto ou de scripts vizinhos do mesmo corpo.

## Transições de tela

Em `06_motor/transicoes/`: a janela que abre e fecha entre telas (`$1A20`, 14 passos de 4 quadros), o trajeto da pena e a
narração do mapa, a ordem do modo de atração, as biografias e o desfile do final. As mudanças de cor durante as fases
estão em `06_motor/paletas/transicoes_de_paleta_das_fases.csv`.

## Como refazer

1. `tools/ga_captura.lua` e `tools/ga_sons.lua` rodam dentro do MAME e gravam as capturas e os sons.
2. `tools/GoldenAxeDecomp.java` e `tools/ExportaListagem.java` rodam no Ghidra e geram o pseudo-C e a listagem do Z80.
3. `tools/ga_tudo.sh CAPTURAS TRABALHO GRAVACAO SAIDA` refaz este diretório.

O jogo também pode ser compilado de novo a partir do fonte: veja `recompilacao/LEIA-ME.md`, na raiz do projeto.

## Limites conhecidos

- O pseudo-C vem do Ghidra e serve para leitura; não recompila. Duas rotinas (`$A700` e `$A738`) só têm `.asm`.
- Propaganda, abertura e letreiro de luzes não aparecem sozinhos nesta versão. Foram capturados forçando o 68000 a entrar neles.
- As rotinas marcadas "Nenhuma referencia a esta rotina foi encontrada" podem ser código morto ou alcançado por um
  caminho que a análise não viu.
- `$50000` a `$5FFFF` tem cópias de código que o jogo não executa; elas não foram extraídas de novo.
- A tela de seleção desenhada a partir da ROM ainda difere um pouco da foto do MAME; a causa não foi investigada.
- As músicas aparecem só em `07_som/comandos.csv` (`$C0` a `$CC`), sem áudio, porque o pedido era de efeitos sonoros.
