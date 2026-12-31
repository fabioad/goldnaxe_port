# Golden Axe para Super Nintendo

`saida/goldnaxe.sfc` é o Golden Axe de fliperama (System 16B, versão `goldnaxe`) convertido para cartucho de SNES
com SA-1. O programa é o original: cada instrução do 68000 foi traduzida para 65816. Não é uma demonstração nem o
jogo refeito.

    ./compila.sh          gera saida/goldnaxe.sfc a partir de ../game/goldnaxe.zip (pouco mais de 1 minuto)
    ./compila.sh jogar    compila e abre no emulador (EMU=nome escolhe qual)

Precisa de Python 3 com `numpy` e `capstone`. Os montadores são os da pasta `../lib` (`wla-65816`, `wla-spc700`, `wlalink`) e o de
68000 da pasta `../recompilacao/ferramentas`.

| SNES | Fliperama |
|---|---|
| Start | abre o menu, entra na partida, continua |
| Y | ataque |
| B | pulo |
| A ou X | magia |

No menu, qualquer um dos dois controles escolhe: cima e baixo movem, Start ou um botão confirma. O segundo jogador entra com
o Start dele, na escolha de personagem ou no meio da partida. Select não faz nada.

- **ARCADE:** vai para a escolha de personagem, com o jogador que confirmou.
- **OPTIONS, SOUND TEST:** esquerda e direita escolhem entre 13 músicas (BGM), 40 efeitos (SFX) e 20 vozes (VOICE); Start ou
  um botão toca.
- **OPTIONS, BRAZILIAN SKIN ON OFF:** esquerda, direita, Start ou um botão trocam; o que não vale fica apagado. ON (o padrão)
  usa os sprites retocados da Tyris (parada, andar para cima, ataque, arremesso, pulo, ataque para trás e montada nas
  bestas); OFF usa os quadros do fliperama. Vale até desligar o console.
- **OPTIONS, EXIT:** volta ao menu.

Cada jogo começa com 5 créditos. Começar, entrar como segundo jogador e continuar gastam um cada.

**Código de créditos:** na apresentação, antes do Start, aperte cima, cima, baixo, baixo, esquerda, direita, esquerda,
direita, B, A em qualquer um dos controles. Toca o som da ficha e entram mais 5 créditos. Pode ser repetido, até 99.

## Como a conversão funciona

| Fliperama | SNES | Onde está |
|---|---|---|
| 68000 a 10 MHz | SA-1 a 10,7 MHz, código traduzido instrução por instrução | `ferramentas/analise.py`, `tradutor.py`, `asm816.py` |
| Rotinas de apoio (multiplicação, divisão, desvios) | escritas à mão | `fonte/sa1.asm` |
| Microcontrolador i8751 | refeito em 65816 | `fonte/sa1.asm`, `rt_quadro` |
| Chips de tiles e sprites | CPU do SNES converte para BG1, BG2, BG3 e OBJ a cada quadro | `fonte/snes.asm` |
| YM2151 (música e efeitos) e uPD7759 (vozes) | SPC700 com amostras | `fonte/som_spc.asm`, `fonte/som.asm`, `ferramentas/som/` |

**Programa.** O tradutor percorre o código a partir dos vetores e das rotinas vistas em execução no MAME
(`dados/entradas.json`), descobre quais flags e metades de registradores são usados depois e emite só o necessário.
D0-D7 e A0-A7 ficam na página direta, de `$00` a `$3F`. Em `ferramentas/ganchos.py` estão os poucos trechos trocados por
código próprio. Para ler o resultado, com o 68000 ao lado do 65816:

    python3 ferramentas/listagem.py saida/traduzido.asm

**Vídeo.** O System 16B tem 128 paletas de tiles; o SNES, 8. O programa monta as paletas em tempo real, juntando dois
grupos de 8 cores em cada uma, e aproxima as cores quando falta espaço.

**Cenas com 4/5 da largura.** Nas demonstrações e no final, a cena inteira (cenário, figuras e posições) é encolhida de 320
para 256 pontos: de cada 5 colunas sai uma, a que menos falta faz. `ferramentas/demo.py` faz isso na montagem e guarda o
resultado na metade de cima da ROM, que por isso tem 8 MB. O SNES troca os bancos (`$2221`-`$2223`) só durante essas cenas; a
partida usa sempre os gráficos originais. A câmera dessas cenas é fixa e está em `dados/demo.json`.

**Som.** As notas vieram dos registros do YM2151 gravados no MAME. Cada timbre virou uma amostra BRR, gerada com o chip
emulado. Vozes e magias longas não cabem nos 64 KB do SPC700 e são enviadas durante a reprodução.
`dados/som.bin.gz` traz tudo convertido. Para refazer: `GA_SOM=1 ./compila.sh`, com o módulo Python `ymfm` instalado.

## O que foi verificado

- **Programa:** `ferramentas/verifica.c` executa o 68000 (Unicorn) e o 65816 lado a lado e compara registradores e memória a
  cada bloco. Em 225.000 quadros (cerca de 1 hora de jogo), nas várias fases, 0 diferenças. Os trechos de `ganchos.py` que
  mudam a ordem das operações são comparados no fim, não a cada bloco.
- **Emuladores:** snes9x, bsnes e Mesen.
- **Som:** os 53 efeitos e vozes foram comparados com as gravações do MAME (duração, volume e espectro), e as 13 músicas,
  com o YM2151 emulado.
- **Dois jogadores:** entrada na escolha de personagem, entrada no meio da fase e combate.
- **Sprites:** em 10.000 quadros das 5 fases, a lista enviada ao SNES foi comparada com um cálculo independente da posição de cada
  bloco (cerca de 356.000): 0 diferenças.

Não foi testado em um SNES real.

## Diferenças em relação ao fliperama

- **Tela da SEGA:** entra no lugar do aviso do FBI, com o jingle. O logotipo fica parado e só as cores mudam, a 30 imagens
  por segundo. Os dados estão em `dados/sega.npz`; para refazer a partir de outro vídeo e som:
  `python3 ferramentas/sega.py video.mp4 jingle.wav` (pede `ffmpeg` e `gcc`).
- **Menu e créditos:** não há ficha. `1 OR 2 PLAYER START` fica no lugar de `INSERT COIN`, e o Start abre o menu. Sem créditos,
  o jogo acaba sem a contagem do `CONTINUE`. O menu é código novo em 68000 (`fonte/menu.s`), encaixado no original por
  `ferramentas/menu.py` e traduzido junto com ele. O número de créditos é `CREDITOS`, em
  `fonte/menu.s`; `PREMIO` é quanto o código dá. O mostrador ganhou um segundo algarismo (no fliperama o máximo é 9). Parado
  por 30 segundos, o menu volta à apresentação.
- **BRAZILIAN SKIN:** 32 quadros retocados da Tyris (`dados/tyris.npz`), somados aos originais por `ferramentas/tyris.py`, ponto
  por ponto como nos PNG. Nos vistos de costas e no ataque para trás o pano é vermelho; nos outros, prateado. Para refazer a
  partir dos PNG: `python3 ferramentas/tyris.py PASTA` (a pasta `rom_snes_tyris`; os dois da
  Tyris montada vêm de `PASTA/../out/sprites`; pede Pillow).
- **Música na apresentação:** no fliperama ela só tem efeitos. Aqui, a música da escolha de personagem começa quando a tela
  da SEGA termina, segue por títulos, demonstrações e biografias, e para quando a tela da SEGA volta ou começa uma partida.
- **Largura:** o SNES mostra 256 pontos e o fliperama, 320. A imagem acompanha o jogador. O
  título, a biografia do AX-BATTLER e o mapa do final foram refeitos para caber (`ferramentas/telas.py`). As
  demonstrações e as duas cenas do final (fliperama e rua) aparecem inteiras, com 4/5 da largura (veja acima). A escolha
  de personagem, o mapa entre as fases e o ranking com dois jogadores ainda aparecem cortados dos lados.
- **Quadros pulados:** a imagem é redesenhada quase sempre a 60 quadros por segundo. Em partidas de 20.000 quadros, uma em
  cada fase inicial (0 a 4), a média foi de 58,5 a 59,7 por segundo no bsnes e de 59,0 a 59,8 no snes9x. O que falta fica em
  poucas cenas, com magias grandes ou chefes: nelas o desenho pode cair por instantes para 30 a 50 por segundo.
- **Animação atrasada:** quando entram muitas figuras novas ao mesmo tempo, um personagem pode mostrar a pose anterior por até 3
  quadros (0,05 s), em vez de a tela inteira perder um quadro. O jogo em si não atrasa.
- **Cores:** há pequenas diferenças de cor na água de uma fase e durante alguns clarões. Os retratos da barra de energia
  são sprites, com a paleta do próprio personagem (a camada de texto só dá 3 cores por bloco): os da Tyris e do Gilius têm
  de uma a três cores ligeiramente diferentes. Com muitas figuras na altura da barra, algumas linhas do retrato somem por
  instantes (o SNES só mostra 34 blocos de sprite por linha).
- **Sprites com zoom** aparecem no tamanho normal.
- **Timbre:** as músicas têm as mesmas notas, mas são amostras, sem o vibrato fino do YM2151.
  Efeitos ocupam até 3 das 8 vozes e calam por instantes os canais menos importantes da música.

## Exercícios sugeridos

1. Troque os botões na tabela `tab_ctl`, no fim de `fonte/snes.asm`, e recompile.
2. Em `saida/traduzido.asm`, procure `; 0306A` e compare com
   `../extraido/06_motor/partida/codigo/interrupcao_entradas_e_fila_de_som.asm`. É a cópia da lista de sprites; no
   fliperama ela percorre 384 posições por quadro, quase todas vazias. Por que valeu a pena reescrevê-la?
3. O 65816 guarda o byte baixo primeiro e o 68000, o alto. Descubra como `tradutor.py` acessa um byte isolado da memória.

A ROM contém o jogo da Sega: use só em aula e não distribua.
