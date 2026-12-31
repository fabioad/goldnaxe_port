"""Menu do Start (ARCADE e OPTIONS), creditos e codigo secreto: monta fonte/menu.s, em 68000, e o encaixa no programa original.

O tradutor recebe a ROM ja' com o menu, e ele vira 65816 junto com o resto."""
import os, struct, subprocess, tempfile
AQUI = os.path.dirname(os.path.abspath(__file__)); FONTE = AQUI + '/../fonte/menu.s'; USR = AQUI + '/../../recompilacao/ferramentas/usr'
BASE, FIM = 0x3B800, 0x3C000                                             # parte livre da ROM do 68000, entre telas.py e o jingle
SALTOS = {0x31A4: ('r_start', 6), 0x650: ('r_atracao', 8), 0x13CC: ('r_sem_1', 6), 0x14D2: ('r_sem_2', 6), 0x3110: ('r_quadro', 8), 0x3F36: ('r_numero', 8)}      # endereco: rotina, bytes trocados
TROCAS = {0x333A: (0x0A, 0x64), 0x3EF0: (0x7208, 0x7209)}                 # contador de creditos ate 99 (era 9); apaga um algarismo a mais no mostrador


def monta():
    """(bytes do menu, rotulos)"""
    amb = dict(os.environ, LD_LIBRARY_PATH=USR + '/lib/x86_64-linux-gnu'); f = lambda n, *a: subprocess.run([f'{USR}/bin/m68k-linux-gnu-{n}', *a], check=True, env=amb, capture_output=True, text=True).stdout
    with tempfile.TemporaryDirectory() as d:
        o, e, b = d + '/m.o', d + '/m.elf', d + '/m.bin'
        try: f('as', '--mri', '-m68000', '--register-prefix-optional', '-o', o, FONTE); f('ld', f'-Ttext={BASE:#x}', '-e', '0', '-o', e, o); f('objcopy', '-O', 'binary', '-j', '.text', e, b)
        except subprocess.CalledProcessError as x: raise SystemExit(x.stdout + x.stderr)
        rot = {l.split()[2]: int(l.split()[0], 16) for l in f('nm', e).splitlines()}; c = open(b, 'rb').read()
    assert len(c) <= FIM - BASE; return c, rot


def aplica(rom):
    """a ROM com o menu, os saltos para ele e sem o INSERT COIN"""
    p = bytearray(rom); c, rot = monta(); assert set(p[BASE:BASE + len(c)]) == {255}; p[BASE:BASE + len(c)] = c
    for a, (r, n) in SALTOS.items(): p[a:a + n] = b'\x4e\xf9' + struct.pack('>I', rot[r]) + b'\x4e\x71' * (n // 2 - 3)
    for a, (v, n) in TROCAS.items(): assert p[a:a + 2] == struct.pack('>H', v); p[a:a + 2] = struct.pack('>H', n)
    k = p.index(b'INSERT COIN', 0x2B9A, 0x2BB0); p[k:k + 11] = b' ' * 11
    return bytes(p)
