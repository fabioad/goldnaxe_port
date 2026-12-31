# IA da CPU e posicionamento dos inimigos

## Aparição

Cada fase tem uma lista de registros de 12 bytes (`tabelas/aparicao_dos_inimigos.csv`), lida por `$C274`. Quando a câmera
passa de `camera_x`, o jogo cria o objeto em (`x`, `z`) com o inicializador indicado. O inimigo só entra em ação quando o
número de inimigos vivos (`$ED5A`) é menor ou igual a `espera_ate_restarem`. É assim que o jogo monta as ondas.

A câmera para nos pontos de `tabelas/paradas_de_camera.csv` até a onda acabar (`$BFAC`). Depois disso aparece a seta GO.
As faixas em que se pode andar estão em `tabelas/limites_de_z_do_chao.csv` (lidas por `$C336`).

## Decisão, a cada quadro

1. **Alvo.** O jogo guarda, para cada inimigo, o jogador mais próximo e o quadrado da distância até cada um (`$ED60`).
2. **Vaga.** Há uma vaga à esquerda e uma à direita de cada jogador (`$ED5C` a `$ED5F`). Só quem ocupa uma vaga avança.
   Os outros mantêm distância. É por isso que os inimigos cercam o jogador em vez de se empilhar.
3. **Movimento.** A direção vira um índice de 16 velocidades (`$198A4`). Alinhado e longe (|dZ| < 3 e |dX| >= $60), o
   soldado pode fazer a investida (`$18F48`).
4. **Ataque.** Cada inimigo só decide atacar em um de cada oito quadros, conforme o seu número (`$1938C`), o que evita
   golpes simultâneos.
5. **Golpe.** `$A95A` escolhe pela distância e pelo estado do alvo. Exige |dZ| < 8 e altura parecida.

| Resultado | Golpe |
|---|---|
| 0 e 1 | começo e continuação do combo |
| 2 e 3 | golpes com o cabo da arma |
| 4 | finalizador, à distância de $20 ou mais |
| 5 | golpe contra adversário caído |
| 6 | agarrão, a menos de $18 |

O jogador usa a mesma lógica em `$A98E`: o botão de ataque é um só, e a distância decide o golpe.

## Máquina de estados

Os soldados de elmo e de maça, as amazonas e os esqueletos usam a mesma máquina de 27 estados
(`tabelas/estados_da_infantaria.csv`). Gigantes, cavaleiro, montarias e Death Adder têm tabelas próprias, nas suas pastas.

`tabelas/valores_iniciais_por_inimigo.csv` mostra o que cada inicializador grava no objeto. Campos sem significado
conhecido aparecem só com o deslocamento.
