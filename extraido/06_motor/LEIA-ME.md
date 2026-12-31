# Motor do jogo

| Pasta | Conteúdo |
|---|---|
| `interpretadores/` | as rotinas que leem os scripts de animação |
| `objetos/` | criação, física e desenho dos objetos |
| `partida/` | laço principal, placar, textos e modo de atração |
| `transicoes/` | janela entre telas e, em `tabelas/`, os dados das transições |
| `magias/` | parte comum das magias |
| `sprites/` | os 1177 quadros de sprite da ROM, e `quadros.csv` com tamanho e endereço |
| `tiles/` | os 16384 tiles de 8x8 |
| `paletas/` | paletas de sprite e mudanças de cor das fases |

`mapa_do_programa.csv` liga cada faixa da ROM ao seu arquivo. `simbolos.csv` lista as rotinas nomeadas.
