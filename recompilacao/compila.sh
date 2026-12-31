#!/bin/bash
# Monta Golden Axe (68000 + Z80) e gera saida/goldnaxe.zip, que o MAME executa.
# uso: ./compila.sh          monta e compara com a ROM original
#      ./compila.sh jogar    monta, compara e abre no MAME
set -e
cd "$(dirname "$0")"
export PATH="$PWD/ferramentas/usr/bin:$PATH" LD_LIBRARY_PATH="$PWD/ferramentas/usr/lib/x86_64-linux-gnu"
for f in m68k-linux-gnu-as z80asm; do
  command -v $f >/dev/null || { echo "Falta $f. Instale com: sudo apt install binutils-m68k-linux-gnu z80asm"; exit 1; }
done
rm -rf saida; mkdir -p saida/obj
echo "== 68000"
( cd fonte/68000 && m68k-linux-gnu-as --mri -m68000 --register-prefix-optional -o ../../saida/obj/principal.o principal.s )
m68k-linux-gnu-ld -Ttext=0 -e 0 -Map saida/obj/principal.map -o saida/obj/principal.elf saida/obj/principal.o
m68k-linux-gnu-objcopy -O binary -j .text saida/obj/principal.elf saida/obj/68000.bin
echo "== Z80"
( cd fonte/z80 && z80asm -o ../../saida/obj/z80.bin driver_de_som.s )
echo "== ROMs"
python3 -I empacota.py ../game/goldnaxe.zip saida
[ "$1" = jogar ] && exec mame -rompath saida -window goldnaxe
exit 0
