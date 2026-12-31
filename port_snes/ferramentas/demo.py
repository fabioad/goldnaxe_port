"""Demonstracoes (modo de atracao) e final com 4/5 da largura: os 320 pontos do fliperama cabem nos 256 do SNES.

A ROM tem 8 MB. A metade de cima repete os bancos D0-FF com tiles e quadros de sprite ja encolhidos; o SNES liga esses
blocos ($2221-$2223) so enquanto uma dessas cenas esta na tela, e a partida usa sempre os originais.

  bloco 4   mapas encolhidos das quatro cenas (demonstracoes nas fases 0, 2 e 4; final): 8 paginas cada (0-3 frente, 6-9 fundo)
  bloco 5   D0-D3 iguais; D4-D9 tiles; DA-DB celulas dos quadros novos; DC-DF celulas
  bloco 6   E0-EF celulas
  bloco 7   F0-F2 tiles opacos; F3 diretorio; F4 tile vazio e paleta de cada tile; o resto igual

De cada 5 colunas sai uma. O tile novo nao cabe no codigo do System 16B (que traz a paleta dentro do numero), entao a
palavra do mapa e' so o numero do tile e a paleta vem de uma tabela.

demo.py mede PASTA [final]   refaz em dados/demo.json as cores e o caminho da camera das demonstracoes (ou do final), a partir
dos .st gravados por testes/front.c com EST=1"""
import collections, glob, json, os, sys
import numpy as np
AQUI = os.path.dirname(os.path.abspath(__file__)); ARQ = AQUI + '/../dados/demo.json'
FASES = (0, 2, 4, 'final')                                               # numero da cena = posicao aqui
BLOCOSF = 0x6F130                                                        # os 9 blocos de tiles do final ($365BA)
COLS, LINS = 128, 64                                                     # tamanho do mapa encolhido, em tiles
VISTA = 800                                                              # tiles diferentes por vez (a VRAM tem lugar para 959), contando os que acabaram de sair da tela
RASTRO = 9                                                               # medidas (de 10 quadros) em que um tile que saiu da tela ainda ocupa a VRAM
GROSSO = 4                                                               # maior erro de cor aceito, por ponto (de 93), ao trocar um tile por um parecido
MAXT = 0x3000                                                            # tiles ao todo: 3 bancos de opacos
B_OPACO = (0xF0, 0xF1, 0xF2)
PALT, VAZIO = 0xF49000, 0xF44000
VAGOS = ((0xDA0000, 0xDC0000),)                                          # depois dos MAXT tiles: celulas dos quadros novos que nao couberem antes de B_OPACO


def rgb(w): w = np.asarray(w, int); return np.stack([(w >> 4 * k & 15) << 1 | (w >> 12 + k & 1) for k in range(3)], -1)
def m45(x): return 4 * x // 5


# ---------------------------------------------------------------------------------------------- encolher
def colunas(dif, w):
    """uma coluna por grupo de 5: a que menos difere de uma vizinha (dif), sem encostar na anterior"""
    r = []
    for g in range(0, w, 5):
        c = range(g, min(g + 5, w))
        if len(c) < 3: break                                             # largura final = ceil(4w/5)
        r.append(min(c, key=lambda x: dif[x] * (1.5 if r and x - r[-1] < 3 else 1)))
    return r


def quadro(a):
    b = np.pad(a, ((0, 0), (1, 1))).astype(int); m = b[:, 1:-1]
    return np.delete(a, colunas(np.minimum((m != b[:, :-2]).sum(0), (m != b[:, 2:]).sum(0)), a.shape[1]), 1)


def pontos(W, T, banco, cor, fundo):
    """palavras S16 (64 x 160) -> pontos, paletas e cores"""
    P = T[np.where(W & 0x1000, W & 0xFFF | banco << 12, W & 0xFFF)].transpose(0, 2, 1, 3).reshape(W.shape[0] * 8, -1); L = np.repeat(np.repeat(W >> 6 & 127, 8, 0), 8, 1)
    return P, L, cor[0][L, P] * ((P > 0) | fundo)[..., None]


def uniforme(I):
    """a mesma coluna sai em todos os grupos de 5, para os padroes do cenario continuarem repetindo -> (linha, grupo): coluna"""
    d = np.abs(np.diff(I, axis=1)).sum((0, 2)); d = np.minimum(np.r_[d[:1], d], np.r_[d, d[-1:]])
    return np.full((I.shape[0], I.shape[1] // 5), min(range(5), key=lambda k: d[k::5].sum()))


def costura(I, pena=15):
    """em cada grupo de 5 o corte desce linha a linha pelo ponto que menos falta faz: os letreiros do final continuam legiveis, mas gasta mais tiles"""
    h, w, _ = I.shape; E = np.pad(I, ((0, 0), (1, 1), (0, 0)), mode='edge'); C = np.minimum(np.abs(I - E[:, :-2]).sum(-1), np.abs(I - E[:, 2:]).sum(-1)).reshape(h, -1, 5)
    g = np.arange(5); salto = pena * np.minimum(np.abs(g[:, None] - g), 2); A = C[0]; volta = []
    for y in range(1, h): t = A[:, :, None] + salto; volta.append(t.argmin(1)); A = t.min(1) + C[y]
    K = [A.argmin(1)]
    for v in volta[::-1]: K.append(v[np.arange(len(A)), K[-1]])
    return np.array(K[::-1])


def tira(X, K):
    m = np.ones(X.shape, bool); m[np.arange(len(K))[:, None], np.arange(K.shape[1]) * 5 + K] = False
    return X[m].reshape(len(X), -1)


def tiles(P, L, cor, fundo, D):
    """mapa de numeros em D {(pontos, paleta): numero}; onde duas paletas se encontram, fica a que erra menos"""
    M = np.zeros((LINS, COLS), int)
    for y, x in np.ndindex(LINS, COLS):
        s = np.s_[y * 8:y * 8 + 8, x * 8:x * 8 + 8]; p, q = P[s], L[s]; us = set(q.ravel().tolist()) if fundo else set(q[p > 0].tolist())
        if len(us) < 2: k = (p.tobytes(), us.pop() if us else 0)
        else:
            C = cor[:, q, p]; best = None
            for u in sorted(us):
                d = np.abs(C[:, :, :, None] - cor[:, u][:, None, None]).sum(-1).mean(0)
                if not fundo: d[..., 0] = np.where(p == 0, -1, 1e6)
                e = d.min(-1).sum()
                if best is None or e < best[0]: best = (e, d.argmin(-1).astype(np.uint8), u)
            k = (best[1].tobytes(), best[2])
        M[y, x] = D.setdefault(k, len(D))
    return M


def tapa(F, B, T, desl):
    """celulas do fundo que a frente cobre em todas as posicoes da camera repetem a vizinha: nao gastam VRAM"""
    op = T[F].transpose(0, 2, 1, 3).reshape(LINS * 8, COLS * 8) > 0; v = np.zeros_like(op)
    for d in desl: v |= ~np.roll(op, d, 1)
    v = v.reshape(LINS, 8, COLS, 8).any((1, 3)); B = B.copy()
    for y in range(LINS):
        for x in range(1, COLS):
            if not v[y, x]: B[y, x] = B[y, x - 1]
    return B


def janela(M, x, y): x = m45(x) >> 3; return M[y >> 3:(y >> 3) + 32, max(x, 0):x + 34]


def junta(F, B, tf, tb, cor, cams, rastro):
    """funde tiles quase iguais, da mesma camada e paleta, ate caber em VISTA o que a camera mostra de uma vez.
    Quem aparece menos cede ao que aparece mais, e o preco e' o erro vezes as celulas trocadas"""
    n = len(tf); px = np.array([np.frombuffer(k[0], np.uint8) for k in tf + tb]); pal = np.array([k[1] for k in tf + tb]); cam = np.arange(len(px)) >= n
    I = cor[0][pal[:, None], px].astype(np.int16); I[~cam & True] += np.where(px[~cam] == 0, 200, 0)[..., None].astype(np.int16)      # frente: transparente so combina com transparente
    vz = ~cam & (px == 0).all(1); novo = np.arange(len(px)); vis = [set(np.unique(janela(F, a, y))) | set(np.unique(janela(B, b, y)) + n) for a, b, y in cams]
    usos = np.bincount(np.r_[F.ravel(), B.ravel() + n], minlength=len(px))
    def acha(i):
        while novo[i] != i: i = novo[i]
        return i
    def novos(r): return [i for i in range(len(px)) if i == r or novo[i] != i and acha(i) == r]
    for t in range(len(cams)):
        s = set().union(*vis[max(0, t - rastro):t + 1]); s = sorted({acha(i) for i in s if not vz[i]}); falta = len(s) - VISTA
        if falta <= 0: continue
        s = np.array(s); g = cam[s] * 128 + pal[s]; c = []
        for k in np.unique(g):
            j = s[g == k]
            for a in range(len(j) - 1): d = np.abs(I[j[a + 1:]] - I[j[a]]).sum((1, 2)) * np.minimum(usos[j[a + 1:]], usos[j[a]]); c += [(int(v), int(j[a]), int(b)) for v, b in zip(d, j[a + 1:])]
        for v, a, b in sorted(c):
            a, b = acha(a), acha(b)
            if a == b: continue
            if usos[b] > usos[a]: a, b = b, a
            if np.abs(I[novos(b)] - I[a]).sum((1, 2)).max() > GROSSO * 64: continue                 # as trocas em cadeia nao podem ir longe
            novo[b] = a; usos[a] += usos[b]; falta -= 1
            if not falta: break
    r = np.array([acha(i) for i in range(len(px))]); e = np.abs(I[r] - I).sum((1, 2)); return r[F], r[B + n] - n, e.max(), (e > 0).sum()


def palavras(R, f):
    """palavras das duas camadas: 6 paginas de 32 x 64 cada"""
    if f == 'final':
        m = bytearray(0x10000); a = BLOCOSF
        for _ in range(9): a, _x = R.bloco(a, m)
        return list(np.frombuffer(m, '>u2')[:0x6000].astype(int).reshape(2, -1))
    _, _, (ha, hb, la, lb) = R.fase_tilemap(f); return [np.frombuffer(h, np.uint8).astype(int) << 8 | np.frombuffer(l, np.uint8) for h, l in ((ha, la), (hb, lb))]


def gera(R, T):
    """-> (tiles da frente e do fundo [(pontos, paleta)], mapas [(frente, fundo)] por cena, inicio dos tiles do fundo)"""
    J = json.load(open(ARQ)); DF, DB = {}, {}; mapas = []
    for c in J['cenas']:
        W = palavras(R, c['fase'])
        cor = np.zeros((len(c['cores']), 128, 8, 3), int)
        for i, s in enumerate(c['cores']):
            for k, v in s.items(): cor[i, int(k)] = rgb(v)
        f, b = {}, {}; X = []
        for w in W: g = w.reshape(6, 32, 64); g = np.block([[g[0], g[2], g[4]], [g[1], g[3], g[5]]])[:, :COLS * 5 // 4]; X.append(pontos(g, T, c['banco'], cor, len(X)))
        if c['fase'] == 'final': K = [costura(np.where(X[0][0][..., None] > 0, X[0][2], X[1][2]))] * 2      # camadas paradas: um corte so, pela imagem pronta
        else: K = [uniforme(x[2]) for x in X]
        M = [tiles(tira(x[0], k), tira(x[1], k), cor, D is b, D) for x, k, D in zip(X, K, (f, b))]
        tf = np.array([np.frombuffer(k[0], np.uint8).reshape(8, 8) for k in f]); desl = {m45(x) - m45(z) for x, z, _ in c['camera']}
        F, B = M; B = tapa(F, B, tf, sorted(desl | {min(desl) - 1, max(desl) + 1} if len(desl) > 1 else desl))
        F, B, pior, nj = junta(F, B, list(f), list(b), cor, c['camera'], 0 if c['fase'] == 'final' else RASTRO)     # no final a cena troca de vez
        for m, D, tot in ((F, list(f), DF), (B, list(b), DB)): m[:] = np.vectorize(lambda i: tot.setdefault(D[i], len(tot)))(m)
        v = max(len(np.unique(janela(F, x, y))) + len(np.unique(janela(B, z, y))) for x, z, y in c['camera'])
        print(f"cena 4/5, {c['fase']}: ate {v} tiles por vez; {nj} trocados por parecidos, o pior com erro de {pior / 64:.1f} por ponto (de 93)"); mapas.append((F, B))
    assert len(DF) <= 0x2000 and len(DB) <= 0x2000 and len(DF) + len(DB) <= MAXT, (len(DF), len(DB))
    return list(DF) + list(DB), mapas, len(DF)


class Encolhida:
    """a ROM com os quadros de sprite em 4/5 da largura"""
    def __init__(s, R): s.R = R
    def quadro_info(s, n): return s.R.quadro_info(n)
    def quadro(s, n): return quadro(s.R.quadro(n))


def blocos():
    """-> ([(endereco nos bancos C0-FF, bytes)] para os blocos 5-7, bloco 4, constantes)"""
    import graficos as G, tyris; R = G.Rom(); T = R.s16.tiles; nt, mapas, nf = gera(R, T)
    px = np.array([np.frombuffer(k[0], np.uint8).reshape(8, 8) for k in nt]); t, vz = G.tiles(px); o = G.opacos(px); 
    novos = [np.zeros((1, 1), np.uint8)] * (tyris.NOVO - G.N_QUADROS) + [quadro(q) for q in tyris.quadros(R)]      # os do titulo nao aparecem aqui, mas os numeros tem de ser os mesmos
    c, reg, idx, soltos = G.sprites(Encolhida(R), novos, {}, B_OPACO[0] << 16, VAGOS)
    assert len(c) <= B_OPACO[0] - G.B_CEL << 16 and len(reg) + 0x1000 < 0x10000
    b = [(G.B_TILES << 16, t.ljust(0x80000, b'\xff')), (G.B_CEL << 16, c.ljust(B_OPACO[0] - G.B_CEL << 16, b'\xff')), (B_OPACO[0] << 16, o.ljust(0x30000, b'\xff'))] + soltos
    b += [(G.B_DIR << 16, idx.ljust(0x1000, b'\0')), (G.B_DIR << 16 | 0x1000, reg), (VAZIO, vz), (PALT, bytes(k[1] for k in nt))]
    m = bytearray()
    for F, B in mapas:                                                   # paginas na ordem 0-3, 6-9: esquerda em cima, esquerda embaixo, direita em cima, direita embaixo
        for M in (F, B): m += b''.join(M[l:l + 32, k:k + 64].astype('<u2').tobytes() for k in (0, 64) for l in (0, 32))
    print(f'demonstracoes: {nf} tiles de frente e {len(nt) - nf} de fundo, celulas {len(c) >> 10} KB, mapas {len(m) >> 10} KB')
    return b, bytes(m), dict(FUNDOD=nf, PALT=PALT, BOPD=B_OPACO[0])


# ---------------------------------------------------------------------------------------------- medida
def mede(pasta, final=False):
    """cores e camera das demonstracoes, dos estados gravados: BW-RAM (bancos 40-43)"""
    sys.path.insert(0, AQUI + '/../../tools'); from ga_dados import Rom; R = Rom()
    cenas = {f: dict(fase=f, camera=[], pal=collections.Counter()) for f in FASES if (f == 'final') == final}
    for n in sorted(glob.glob(pasta + '/*.st')):
        d = open(n, 'rb').read(); w = lambda b, a: int.from_bytes(d[(b - 0x40 << 16) + a:][:2], 'little')
        pf, pb = w(0x42, 0xE80), w(0x42, 0xE82); f = 'final' if final else w(0x40, 0xED4A) >> 8
        if not (final or w(0x40, 0xEC26) & 0x100) or not w(0x40, 0xEC18) & 0x2000 or f not in cenas or (pf >> 4 & 14) not in (0, 2, 14) or (pb >> 4 & 14) not in (6, 8, 14): continue
        def x(reg, pg, base): p = 0xC0 - reg & 0x3FF; k = pg >> (4 if p & 512 else 0) & 15; return ((k - base >> 1) if k < 14 else -1) * 512 + (p & 511)
        y = w(0x42, 0xE90) + (256 if pf & 1 else 0) & 511; c = cenas[f]; p = [x(w(0x42, 0xE98), pf, 0), x(w(0x42, 0xE9A), pb, 6), y]; c['banco'] = w(0x40, 0xEC94) & 3; c['pal'][d[0x30000:0x30800]] += 1
        if not c['camera'] or c['camera'][-1] != p: c['camera'].append(p)
    for c in cenas.values():
        us = sorted(set((np.concatenate(palavras(R, c['fase'])) >> 6 & 127).tolist())); L = []
        for p, _ in c.pop('pal').most_common(40):
            s = {u: [int.from_bytes(p[16 * u + 2 * k:][:2], 'little') for k in range(8)] for u in us}
            if s not in L: L.append(s)
        c['cores'] = L[:4]
    velhas = {c['fase']: c for c in json.load(open(ARQ))['cenas']} if os.path.exists(ARQ) else {}; todas = {**velhas, **cenas}
    json.dump(dict(cenas=[todas[f] for f in FASES if f in todas]), open(ARQ, 'w'), separators=(',', ':')); print({f: (len(c['camera']), c['banco'], len(c['cores'])) for f, c in cenas.items()}, os.path.getsize(ARQ))


if __name__ == '__main__': mede(sys.argv[2], 'final' in sys.argv[3:])
