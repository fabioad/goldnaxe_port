#!/usr/bin/env python3
"""Monta a ROM de SNES (SA-1) de Golden Axe a partir da ROM 68000 original.

Uso: compila.py [saida.sfc] [maincpu.bin]      (sem maincpu.bin, le ../game/goldnaxe.zip e poe o menu)
GA_OBJ = pasta de trabalho; GA_SOM=1 refaz o som em vez de usar dados/som.bin.gz (pede o modulo ymfm)"""
import os, re, struct, subprocess, sys
AQUI = os.path.dirname(os.path.abspath(__file__)); BASE = os.path.dirname(AQUI); RAIZ = os.path.dirname(BASE)
sys.path.insert(0, AQUI)
import demo, graficos, gzip, hashlib, menu, pickle, sega
from asm816 import monta
OBJD = os.environ.setdefault('GA_OBJ', BASE + '/obj'); os.makedirs(OBJD, exist_ok=True)
BIN = RAIZ + '/lib/devkitsnes/bin/'
CODB = list(range(0xC1, 0xC5))                                           # bancos do codigo traduzido
TABL, TABB = 0xC0C000, 0xC0D000
BIND = 0xD0                                                              # bancos D0-D3: no lugar de cada entrada do 68000, o indice da rotina traduzida


def wla(defs):
    open(OBJD + '/defs.inc', 'w').write(''.join(f'.DEFINE {k} ${v:06X}\n' for k, v in defs.items()))
    r = subprocess.run([BIN + 'wla-65816'] + (['-D', 'MEDE=1'] if os.environ.get('MEDE') else []) + ['-I', OBJD, '-I', BASE + '/fonte', '-o', OBJD + '/snes.o', BASE + '/fonte/principal.asm'], capture_output=True, text=True, cwd=OBJD)
    if r.returncode: sys.exit(r.stdout + r.stderr)
    open(OBJD + '/link', 'w').write('[objects]\nsnes.o\n')
    r = subprocess.run([BIN + 'wlalink', '-S', OBJD + '/link', OBJD + '/snes.bin'], capture_output=True, text=True, cwd=OBJD)
    if r.returncode: sys.exit(r.stdout + r.stderr)
    sim = {}
    for l in open(OBJD + '/snes.sym'):
        m = re.match(r'([0-9a-f]{2}):([0-9a-f]{4}) (\S+)', l)
        if m: sim[m[3]] = int(m[1], 16) << 16 | int(m[2], 16)
    return open(OBJD + '/snes.bin', 'rb').read(), sim


def som_pronto():
    """som ja convertido: (endereco, tamanho, bytes) em sequencia"""
    b = gzip.open(BASE + '/dados/som.bin.gz', 'rb').read(); r = []; p = 0
    while p < len(b): e, n = struct.unpack_from('<II', b, p); r.append((e, b[p + 8:p + 8 + n])); p += 8 + n
    return r


def traduz(rom68):
    """traducao 68000 -> 65816 (demorada): refeita so quando as ferramentas mudam"""
    h = hashlib.md5(b''.join(open(f'{AQUI}/{n}', 'rb').read() for n in ('analise.py', 'tradutor.py', 'ganchos.py', 'asm816.py', 'sega.py', 'menu.py', 'tyris.py')) + open(sega.DADOS, 'rb').read() + open(rom68, 'rb').read()).hexdigest()
    arq = OBJD + '/traduzido.pkl'
    if os.path.exists(arq):
        d = pickle.load(open(arq, 'rb'))
        if d['h'] == h: return d
    import tradutor, analise, ganchos as G
    t = tradutor.Trad(G.GANCHOS); t.traduz()
    for a, m in t.faltam.items(): print('sem traducao', hex(a), m[:100])
    d = {'h': h, 'it': t.c.it, 'ents': sorted(e for e in analise.ENTIND if e in analise.OPS), 'vivas': dict(enumerate(analise.VENT)) if isinstance(analise.VENT, list) else dict(analise.VENT), 'mudos': set(G.MUDOS)}
    pickle.dump(d, open(arq, 'wb')); return d


def main(rom68, saida):
    prog = open(rom68, 'rb').read()[:0x80000].ljust(0x80000, b'\xff')
    d = traduz(rom68); ents = d['ents']
    base = {'L_400': 0xC10000, 'L_2F60': 0xC10000, 'NENT': len(ents), 'TABL': TABL, 'TABB': TABB, 'BIND': BIND}
    CG = OBJD + '/graf.pkl'
    if not os.path.exists(CG): pickle.dump(graficos.gera(), open(CG, 'wb'))
    blocos, defs, remendos = pickle.load(open(CG, 'rb')); base.update(defs)
    CD = OBJD + '/demo.pkl'
    if not os.path.exists(CD): pickle.dump(demo.blocos(), open(CD, 'wb'))
    bdemo, mdemo, defs = pickle.load(open(CD, 'rb')); base.update(defs)
    _, sim = wla(base)

    def ext(l):
        if isinstance(l, str) and l in sim: return sim[l]
        raise SystemExit(f'rotulo {l if isinstance(l, str) else hex(l)}')
    cod, rot = monta(d['it'], CODB, ext)
    base.update(L_400=rot[0x40E], L_2F60=rot[0x2F60])
    b0, sim2 = wla(base); assert all(sim[k] == sim2[k] for k in sim if k.startswith('rt_'))
    R = bytearray(b'\xff' * 0x400000); R[:0xC000] = b0[:0xC000]
    for b, c in cod.items(): R[(b - 0xC0) << 16:((b - 0xC0) << 16) + len(c)] = c
    prog = bytearray(prog)
    for a, x in remendos: prog[a:a + len(x)] = x                         # telas refeitas para 256 pontos
    img = bytearray(0x80000); img[0::2] = prog[1::2]; img[1::2] = prog[0::2]
    for i, e in enumerate(ents):
        struct.pack_into('<H', R, (BIND - 0xC0 << 16) + e, i); struct.pack_into('<H', R, (TABL & 0x3FFFFF) + 2 * i, rot[e] & 0xFFFF); struct.pack_into('<H', R, (TABB & 0x3FFFFF) + 2 * i, rot[e] >> 16)
    CS = OBJD + '/som.pkl'
    if os.environ.get('GA_SOM') and not os.path.exists(CS): sys.path.insert(0, AQUI + '/som'); import som; pickle.dump(som.gera(), open(CS, 'wb'))
    if os.path.exists(CS): blocos = blocos + pickle.load(open(CS, 'rb'))
    else: blocos = blocos + som_pronto()
    R[0x80000:0x100000] = img
    for e, x in blocos: o = e & 0x3FFFFF; assert set(R[o:o + len(x)]) <= {255}, hex(e); R[o:o + len(x)] = x
    sega.som(R)
    # demonstracoes e final: bloco 4 = mapas, blocos 5-7 = D0-FF com os graficos encolhidos
    R += mdemo.ljust(0x100000, b'\xff') + R[0x100000:]
    for e, x in bdemo: o = 0x400000 + (e & 0x3FFFFF); R[o:o + len(x)] = x
    # soma de verificacao
    struct.pack_into('<HH', R, 0x7FDC, 0xFFFF, 0); s = sum(R) & 0xFFFF; struct.pack_into('<HH', R, 0x7FDC, s ^ 0xFFFF, s)
    open(saida, 'wb').write(R)
    # mapa para o verificador: endereco SNES, endereco 68000, metades altas vivas
    with open(OBJD + '/mapa.bin', 'wb') as f:
        usado = set()
        for l, e in sorted(((l, e) for l, e in rot.items() if isinstance(l, int)), reverse=True):
            f.write(struct.pack('<III', e, l, d['vivas'][l] >> 5 | (l in d['mudos'] or e in usado) << 31)); usado.add(e)
    open(OBJD + '/simbolos.txt', 'w').write(''.join(f'{v:06x} {k}\n' for k, v in sim2.items()))
    print('codigo:', {hex(b): len(c) for b, c in cod.items()}, 'entradas indiretas:', len(ents))


if __name__ == '__main__':
    saida = sys.argv[1] if len(sys.argv) > 1 else BASE + '/saida/goldnaxe.sfc'; os.makedirs(os.path.dirname(os.path.abspath(saida)), exist_ok=True)
    if len(sys.argv) > 2: rom68 = sys.argv[2]
    else:
        from s16_romset import load_set
        rom68 = OBJD + '/maincpu.bin'; open(rom68, 'wb').write(menu.aplica(load_set()[1]['maincpu']))
    main(rom68, saida)
