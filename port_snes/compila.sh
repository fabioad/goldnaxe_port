#!/bin/bash
# Gera saida/goldnaxe.sfc (Super Nintendo, SA-1) a partir de ../game/goldnaxe.zip.
# uso: ./compila.sh          compila
#      ./compila.sh jogar    compila e abre no emulador (variavel EMU, padrao snes9x ou mesen)
set -e; cd "$(dirname "$0")"; export PYTHONDONTWRITEBYTECODE=1
python3 -c 'import numpy, capstone' 2>/dev/null || { echo "Faltam modulos: pip install numpy capstone"; exit 1; }
[ -x ../lib/devkitsnes/bin/wla-65816 ] || { echo "Falta ../lib/devkitsnes/bin/wla-65816"; exit 1; }
python3 -W ignore ferramentas/compila.py saida/goldnaxe.sfc
echo "ROM: $PWD/saida/goldnaxe.sfc"
if [ "$1" = jogar ]; then
  for e in $EMU snes9x snes9x-gtk mesen bsnes; do command -v $e >/dev/null && exec $e "$PWD/saida/goldnaxe.sfc"; done
  echo "Nenhum emulador encontrado."; exit 1
fi
