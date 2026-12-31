#!/bin/bash
# Refaz extraido/ a partir da ROM e das capturas.  uso: tools/ga_tudo.sh CAPTURAS TRABALHO GRAVACAO SAIDA
#   CAPTURAS  saidas de tools/ga_captura.lua (uma pasta por execucao)
#   TRABALHO  contem decomp.c (Ghidra + tools/GoldenAxeDecomp.java)
#             e, se houver, driver_de_som.asm/.c (Z80, com tools/ExportaListagem.java)
#   GRAVACAO  contem tudo.wav e sons.tsv (tools/ga_sons.lua)
set -e; export GA_CAP=$1; T=$(dirname "$0")
python3 $T/ga_scripts.py | head -1
python3 $T/ga_extrai.py $1 $4 tiles quadros telas modulos | tail -1
python3 $T/ga_codigo.py $2 $1 $4
python3 $T/ga_tabelas.py $4
python3 $T/ga_som.py $3 $4
python3 $T/ga_magias.py $1 $4
python3 $T/ga_folhas.py $4
mkdir -p $4/07_som/driver_z80; cp $2/driver_de_som.* $4/07_som/driver_z80/ 2>/dev/null || true
for f in $T/ga_leia/*.md; do n=$(basename $f .md); [ $n = LEIA-ME ] && cp $f $4/LEIA-ME.md || cp $f $4/$n/LEIA-ME.md; done
