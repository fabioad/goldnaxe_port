# Som

O 68000 põe um número de comando em uma fila (`toca_som`, `$3616`). O Z80 lê o comando e escolhe o caminho:
notas no YM2151 (FM) ou uma amostra no uPD7759.

| Pasta ou arquivo | Conteúdo |
|---|---|
| `comandos.csv` | todos os comandos: duração, endereço, prioridade e rotinas do 68000 que os tocam |
| `efeitos_fm/`, `percussao_fm/` | um WAV por comando, gravado no MAME |
| `amostras_adpcm/` | por amostra: gravação, versão decodificada direto da ROM e dado original |
| `partituras_fm/` | a sequência de cada efeito, comando a comando |
| `instrumentos_e_envelopes/` | registradores do YM2151 por instrumento, envelopes e vibratos |
| `driver_z80/` | desmontagem e pseudo-C do programa do Z80 |

- Nas amostras, `correlacao_com_a_gravacao` compara a versão da ROM com a gravação do MAME em janelas de 0,1 s.
  1 seria igualdade perfeita.
- A percussão (`$81` a `$8F`) é chamada pelas músicas, dentro do próprio Z80.
- Para `$45`, `$92`, `$96`, `$99`, `$9D`, `$A5`, `$B4` e `$B6` nenhuma chamada foi encontrada no 68000. Eles existem no
  driver e foram gravados mesmo assim.
- `chamadas_indiretas.csv` lista as rotinas que calculam o número do som em vez de usar um valor fixo.
