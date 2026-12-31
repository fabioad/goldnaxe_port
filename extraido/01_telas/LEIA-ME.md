# Telas

| Pasta | Conteúdo |
|---|---|
| `tiles/` | tiles de 8x8 que a tela usa, com as paletas em que aparecem |
| `animacoes/` | scripts dos objetos vistos na tela, um diretório por objeto, e `animacoes.csv` com a contagem |
| `cenario/` | só nas fases: camadas de frente e de fundo montadas a partir da ROM, uma versão por paleta |
| `referencia/` | fotos do MAME, para comparar |
| `codigo/` | rotinas próprias da tela e `INDICE.md`, que aponta para o código compartilhado |

Cada fase troca de paleta ao longo do caminho. Por isso `cenario/` tem `paleta1`, `paleta2` e `paleta3`, além da
montagem com a cor certa em cada trecho.

As pastas de animação das fases incluem inimigos, montarias, itens e magias vistos ali durante as capturas. A lista
completa do que a fase cria está em `05_ia_e_posicionamento/tabelas/aparicao_dos_inimigos.csv`.
