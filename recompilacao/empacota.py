#!/usr/bin/env python3
"""Separa o programa montado nas ROMs da placa e monta o zip do MAME.  uso: empacota.py ORIGINAL.zip SAIDA"""
import sys, zipfile, zlib
orig, saida = sys.argv[1:3]
p = open(f'{saida}/obj/68000.bin', 'rb').read(); z = open(f'{saida}/obj/z80.bin', 'rb').read()
if len(p) != 0x80000 or len(z) != 0x8000: sys.exit(f'tamanho errado: 68000 {len(p):#x} (esperado 0x80000), Z80 {len(z):#x} (esperado 0x8000)')
# o 68000 le 16 bits: uma ROM guarda os bytes pares, a outra os impares
novas = {'epr-12545.ic2': p[0::2], 'epr-12544.ic1': p[1::2], 'epr-12390.ic8': z}
# graficos, amostras de voz e microcontrolador i8751: copiados da ROM original, nao ha fonte para eles aqui
copiadas = ['epr-12385.ic19', 'epr-12386.ic20', 'epr-12387.ic21', 'mpr-12378.ic9', 'mpr-12379.ic12', 'mpr-12380.ic10', 'mpr-12381.ic13',
            'mpr-12382.ic11', 'mpr-12383.ic14', 'mpr-12384.ic6', '317-0123a.c2', '315-5298.b9']
iguais = True
with zipfile.ZipFile(orig) as o, zipfile.ZipFile(f'{saida}/goldnaxe.zip', 'w', zipfile.ZIP_DEFLATED) as s:
    for n, d in novas.items():
        a = o.read(n); dif = sum(x != y for x, y in zip(a, d)); iguais &= a == d
        print(f'  montada  {n:<15} CRC {zlib.crc32(d):08x}  original {zlib.crc32(a):08x}  ' + ('IDENTICA' if a == d else f'{dif} bytes diferentes'))
        s.writestr(n, d)
    for n in copiadas: s.writestr(n, o.read(n))
print(f'  copiadas {len(copiadas)} ROMs de dados'); print('  resultado: ' + ('identico ao original' if iguais else 'MODIFICADO em relacao ao original'))
