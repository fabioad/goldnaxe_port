# Inimigos

Cada pasta tem `animacoes/` e `codigo/`. Comece por `folha_1.png` e siga o endereço do script até o
`*_scripts_por_estado.csv` e o `.asm`.

Os números no nome das rotinas (`elmo_1`, `elmo_2`) são as variantes do mesmo inimigo. O jogo repete a máquina de estados
inteira para cada variante, com scripts e constantes próprios. É um bom exemplo de código duplicado por
economia de tempo de CPU ou de desenvolvimento; a ROM não diz qual foi o motivo.

A lógica de decisão está em `../05_ia_e_posicionamento/`.
