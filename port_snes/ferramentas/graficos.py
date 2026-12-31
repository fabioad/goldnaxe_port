"""Converte os graficos do System 16B para os formatos do SNES e devolve os blocos a gravar na ROM.

  tiles   3bpp -> 4bpp (plano 3 = 0): 16384 x 32 bytes
  opacos  os planos 2-3 dos mesmos tiles com o plano 3 ligado onde o pen nao e' 0 (metade alta da subpaleta): 16384 x 16 bytes
  dist    distancia entre componentes de cor: 16 x 256 |nibble baixo - n| e 16 x 256 |nibble alto - n|
  cores   conversao das cores: 2 x 256 palavras
  sprites quadros recortados em celulas 16x16 4bpp, gravadas aos pares (256 bytes: 2 metades de cima, 2 de baixo)
  texto   512 caracteres 3bpp -> 2bpp com o trio de pens escolhido em dados/texto_trios.json
  retratos  os 3 da barra de energia, 16x16 4bpp, nas cores da paleta de sprite do proprio personagem: 3 x 128 bytes
"""
import json, os, struct, sys
import numpy as np
AQUI = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, AQUI + '/../../tools')
from ga_dados import Rom, N_QUADROS
import telas, tyris

B_TILES, B_CEL, B_DIR, B_FONTE = 0xD4, 0xDC, 0xF3, 0xF4                  # primeiros bancos de cada bloco
B_PAG = 0xC0                                                             # banco da pagina 0 das celulas
B_OPACO, DIST, CORT = (0xC5, 0xC6, 0xC7, 0xFF), 0xC0E000, 0xC0DC00
N_TILES, N_OPACO, N_VAZIO = 0xF58000, 0xD3C000, 0x4C00                   # tiles 4C00-4FFF, que a placa nao tem (telas refeitas)
VAGOS = ((0xF49000, 0xF50000), (0xFE9D00, 0xFF0000), (0xF43200, 0xF44000), (0xD37E00, 0xD3BC00), (0xCBED00, 0xCC0000), (0xF3F000, 0xF40000), (0xF42600, 0xF43000))   # celulas dos quadros novos (compila.py confere que estao livres)


def planos(px, n):
    """px (..., 8, 8) -> bytes SNES com n planos (2 ou 4)"""
    b = [np.packbits((px >> k & 1).astype(np.uint8), axis=-1)[..., 0] for k in range(n)]
    return np.concatenate([np.stack([b[k], b[k + 1]], -1).reshape(*px.shape[:-2], 16) for k in range(0, n, 2)], -1)


def tiles(T):
    # classe: bit 0 = tile todo transparente; bits 1-2 = uso do pen 0 (0 nenhum, 1 pouco, 2 muito)
    d = planos(T, 4); z = (T == 0).sum((1, 2))
    return d.tobytes(), ((z == 64) | np.where(z >= 10, 2, z > 0).astype(np.uint8) << 1).astype(np.uint8).tobytes()


def opacos(T): return planos(np.where(T > 0, T | 8, 0), 4)[:, 16:].tobytes()


def distancias():
    b = np.arange(256)[None]; n = np.arange(16)[:, None]
    return np.concatenate([abs((b & 15) - n), abs((b >> 4) - n)]).astype(np.uint8).tobytes()


def cores():
    """cor S16 (xBGRbbbbggggrrrr) -> SNES = tabela[byte baixo] | tabela[256 + byte alto]"""
    b = np.arange(256); return np.concatenate([(b & 15) << 1 | (b >> 4) << 6, (b & 15) << 11 | (b >> 6 & 1) << 10 | (b >> 5 & 1) << 5 | (b >> 4 & 1)]).astype('<u2').tobytes()


def melhor_corte(m):
    """deslocamento (dx, dy) da grade 16x16 com menos celulas ocupadas"""
    I = np.pad(m, ((16, 31), (16, 31))); best = None
    for dy in range(16):
        for dx in range(16):
            s = I[dy:, dx:]; h, w = s.shape[0] // 16, s.shape[1] // 16
            oc = s[:h * 16, :w * 16].reshape(h, 16, w, 16).any((1, 3)); n = int(oc.sum())
            if best is None or n < best[0]: best = (n, dx, dy, oc)
    return best


def sprites(R, novos, apel, fim=B_DIR << 16, vagos=VAGOS):
    """as celulas dos quadros novos vao depois das do fliperama, ate 'fim', e o que nao couber, em 'vagos'"""
    cel = bytearray(); reg = bytearray(b'\0\0'); idx = []; feitos = {}; vagos = [list(v) for v in vagos]; soltos = []
    for n in range(N_QUADROS + len(novos)):
        end = -n if n >= N_QUADROS or n in apel else R.quadro_info(n)[1]
        if n in apel: idx.append(None); continue
        if end in feitos: idx.append(feitos[end]); continue
        a = novos[n - N_QUADROS] if n >= N_QUADROS else R.quadro(n); m = a > 0
        if not m.any(): feitos[end] = 0; idx.append(0); continue
        nc, dx, dy, oc = melhor_corte(m); P = np.pad(a, ((16, 31), (16, 31)))
        L = [(y * 16 + dy, x * 16 + dx) for y, x in zip(*np.nonzero(oc)) if x * 16 + dx < 256]; o = len(reg)                     # so um quadro (292 px) passa disso
        i = 0
        while i < len(L) - 1:                                      # um par nunca pula uma linha da grade: o corte em cima e embaixo e' por pares
            if L[i + 1][0] - L[i][0] > 16: L.insert(i, L[i])
            i += 2
        assert len(cel) % 256 == 0; g = (len(L) + 1) // 2; lugar = cel; pag = (B_CEL - B_PAG << 8) + (len(cel) >> 8)
        if n >= N_QUADROS:
            if not soltos: vagos.insert(0, [(B_CEL << 16) + len(cel), fim])
            v = next(v for v in vagos if v[1] - v[0] >= g * 256); pag = (v[0] >> 8) - (B_PAG << 8); lugar = bytearray(); soltos.append((v[0], lugar)); v[0] += g * 256
        reg += struct.pack('<BBHHH', len(L), g, a.shape[1], a.shape[0], pag)
        # cada celula em 2 palavras: P = dx + 256*dy, Q = 256*dy - dx (o SNES so soma ou subtrai da base)
        assert max(max(x, y) for y, x in L) < 256
        for y, x in L: reg += struct.pack('<HH', (x - 16 + 256 * (y - 16)) & 0xFFFF, (16 - x + 256 * (y - 16)) & 0xFFFF)
        if len(L) & 1: L.append(None)
        for i in range(0, len(L), 2):
            q = np.zeros((16, 32), np.uint8)
            for j, c in enumerate(L[i:i + 2]):
                if c: q[:, 16 * j:16 * j + 16] = P[c[0]:c[0] + 16, c[1]:c[1] + 16]
            lugar += planos(q.reshape(2, 8, 4, 8).transpose(0, 2, 1, 3), 4).tobytes()
        feitos[end] = o; idx.append(o)
    for n, v in apel.items(): idx[n] = idx[v]
    print('quadros novos:', len(novos), 'celulas', sum(len(b) for _, b in soltos) >> 10, 'KB, sobram', [v[1] - v[0] for v in vagos])
    return bytes(cel), bytes(reg), struct.pack(f'<{len(idx)}H', *idx), [(a, bytes(b)) for a, b in soltos]


def texto(T):
    J = json.load(open(AQUI + '/../dados/texto_trios.json')); d = bytearray()
    for c in range(512): d += planos(np.array(J['pens'][c], np.uint8)[T[c]], 2).tobytes()
    vz = (T[:512] == 0).all((1, 2))
    trio = bytes(255 if vz[c] else J['trio'][c] for c in range(512))
    return bytes(d), trio, b''.join(bytes([2 * a, 2 * b, 2 * c, 0]) for a, b, c in J['trios'])


# retrato: pens 1-7 da camada de texto -> pens da paleta de sprite do personagem (iguais, ou a cor mais proxima)
PEN_RETRATO = ((0, 3, 5, 6, 7, 8, 9, 10), (0, 2, 5, 6, 8, 9, 10, 11), (0, 2, 5, 6, 7, 8, 12, 13))


def retratos(T): return b''.join(planos(np.array(m, np.uint8)[T[0x1A0 + 4 * p:0x1A4 + 4 * p]], 4).tobytes() for p, m in enumerate(PEN_RETRATO))


def gera():
    R = Rom(); T = R.s16.tiles; blocos = []; defs = {}
    T4, novos, apel, remendos, dt = telas.gera(R, T, N_QUADROS); defs.update(dt)
    assert N_QUADROS + len(novos) == tyris.NOVO; novos += tyris.quadros(R)
    t, vz = tiles(T); c, reg, idx, soltos = sprites(R, novos, apel); f, trio, trios = texto(T)
    blocos += [(B_TILES << 16, t), (B_CEL << 16, c)] + soltos
    t4, vz4 = tiles(T4); blocos += [(N_TILES, t4), (N_OPACO, opacos(T4)), (B_FONTE << 16 | 0x4000 + N_VAZIO, vz4)]; assert N_VAZIO == telas.TX0 & 0xFFF | 0x4000 and len(idx) <= 0x1000
    assert N_QUADROS + len(novos) <= 0x500                               # FCACHE, em snes.asm, vai de $1200 a $16FF
    o = opacos(T); blocos += [(b << 16, o[i << 16:i + 1 << 16]) for i, b in enumerate(B_OPACO)] + [(DIST, distancias()), (CORT, cores())]
    assert len(reg) + 0x1000 < 0x10000 and len(c) <= (B_DIR - B_CEL) << 16
    blocos += [(B_DIR << 16, idx), (B_DIR << 16 | 0x1000, reg), (B_FONTE << 16, f), (B_FONTE << 16 | 0x2000, trio), (B_FONTE << 16 | 0x2200, trios), (B_FONTE << 16 | 0x3000, retratos(T)), (B_FONTE << 16 | 0x4000, vz)]
    defs.update(BOPACO=B_OPACO[0], BOPACO3=B_OPACO[3], DIST=DIST, CORB=CORT, CORA=CORT + 512, BTILES=B_TILES, BCEL=B_PAG, SPRIDX=B_DIR << 16, SPRREG=B_DIR << 16 | 0x1000, FONTE=B_FONTE << 16, TRIOC=B_FONTE << 16 | 0x2000, TRIOS=B_FONTE << 16 | 0x2200, RETR=B_FONTE << 16 | 0x3000, VAZIO=B_FONTE << 16 | 0x4000, NQUAD=N_QUADROS + len(novos), BTNOVO=N_TILES >> 16, BONOVO=N_OPACO >> 16)
    print(f'graficos: tiles {len(t) >> 10} KB, celulas {len(c) >> 10} KB, registros {len(reg)} bytes')
    return blocos, defs, remendos
