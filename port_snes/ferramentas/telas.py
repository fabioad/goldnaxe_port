"""Telas de 320 pontos que nao cabem nos 256 do SNES (atracao e final), refeitas na montagem.

  aviso    a frase WINNERS DON'T USE DRUGS perde as colunas que menos fazem falta; o brasao fica como e'
  biografia 1   o nome anda 2 colunas e a historia fica um pouco mais estreita, ao lado do punho; o desenho nao muda
  mapa do final   mapa e frase mais estreitos, em tiles proprios (banco 4: so existem no SNES)
  titulo   letras e sombra encolhidas; o zoom da placa vira tamanhos prontos

Tudo sai da ROM original: remendos nos dados do 68000, tiles e quadros de sprite novos."""
import struct
import numpy as np

LARGO = 250                                                              # largura das telas refeitas
LIVRE = 0x39600                                                          # fim do codigo na ROM do 68000: so FF dali ate $40000
TX1, PAL_BIO, PAL_NOVA = 0x1F80, 94, 126                                 # tiles lisos do banco 1 e paleta 126, sem uso: historia do AX-BATTLER
TX0 = 0x1C00                                                             # primeiro codigo do banco 4 (paletas 112-127)
PAL_LETRA, PAL_FRENTE, PAL_FUNDO = 1, 26, 32                             # paletas do mapa: todas as da frente sao iguais, e todas as do fundo tambem
# titulo: x = 159 + (x - 159) * ESC / 256
ESC, NIVEIS, REPOUSO = 214, (30, 26, 23, 20, 16, 11, 5), 23
LETRAS, SOMBRA = range(1046, 1054), 1127
X_REPOUSO = (195, 228, 261, 294, 327, 356, 389, 426, 461); QUAL = (0, 1, 2, 3, 4, 5, 6, 7, 4)        # G O L D E N A X E


def bloco(R, a):
    """(deslocamento, matriz de palavras, endereco dos dados, fim)"""
    o, r, c = R.w(a), R.w(a + 2) + 1, R.w(a + 4) + 1
    return o, np.array([R.w(a + 6 + 2 * i) for i in range(r * c)]).reshape(r, c), a + 6, a + 6 + 2 * r * c


def pontos(M, T): return T[M & 0x1FFF].transpose(0, 2, 1, 3).reshape(M.shape[0] * 8, -1)
def em_tiles(P): h, w = P.shape; return P.reshape(h // 8, 8, w // 8, 8).transpose(0, 2, 1, 3)
def palavras(p, a, v): struct.pack_into(f'>{len(v)}H', p, a, *[int(x) & 0xFFFF for x in v])


def colunas_a_tirar(camadas, x0, x1, n):
    """n colunas entre x0 e x1, uma por fatia igual, as que mais se parecem com a vizinha"""
    lim = np.linspace(x0, x1, n + 1).round().astype(int); r = []
    for a, b in zip(lim, lim[1:]):
        c = {x: sum(min((P[:, x] != P[:, x - 1]).sum(), (P[:, x] != P[:, x + 1]).sum()) for P in camadas) + abs(2 * x - a - b) / 50 for x in range(a, b) if not r or x - r[-1] > 4}
        r.append(min(c, key=c.get))
    return r


def aviso(R, p, T):
    """linhas 22 e 23 da tela; as seis paletas do aviso sao iguais, entao so os pens contam"""
    _, B1, _, a = bloco(R, 0x652FE); _, M, d, _ = bloco(R, a); L = M[:2]; P = pontos(L, T); liso = int(np.bincount(L.ravel()).argmax())
    fora = {int(w) for w in B1.flat} | {int(w) for w in M[2:].flat}; meus = sorted({int(w) for w in L.flat} - fora)
    xs = np.nonzero((P != T[liso][0, 0]).any(0))[0]; x0, x1 = int(xs.min()), int(xs.max()) + 1; n = x1 - x0 - LARGO
    Q = np.full_like(P, T[liso][0, 0]); r = np.delete(P[:, x0:x1], [x - x0 for x in colunas_a_tirar([P], x0 + 1, x1 - 1, n)], 1); e = 136 - LARGO // 2; Q[:, e:e + LARGO] = r
    N = np.zeros_like(L); feitos = {T[liso].tobytes(): liso}; Q = em_tiles(Q)
    for i, c in np.ndenumerate(N):
        k = Q[i].tobytes()
        if k not in feitos: feitos[k] = meus.pop(0); T[feitos[k]] = Q[i]
        N[i] = feitos[k]
    palavras(p, d, N.ravel())


class Novos:
    """tiles do banco 4, repartidos em grupos de 64 com a mesma paleta de origem"""
    def __init__(s): s.t = np.zeros((1024, 8, 8), np.uint8); s.pal = {}; s.vagas = {}; s.feitos = {}; s.prox = 0
    def poe(s, px, pal):
        k = (px.tobytes(), pal)
        if k in s.feitos: return s.feitos[k]
        if not s.vagas.get(pal): g = s.prox; s.prox += 1; assert g < 16; s.pal[112 + g] = pal; s.vagas[pal] = list(range(g * 64, g * 64 + 64))[(1 if g == 0 else 0):]
        i = s.vagas[pal].pop(0); s.t[i] = px; s.feitos[k] = TX0 + i; return TX0 + i


def mapa(R, p, T):
    N = Novos(); le = lambda a: np.array([R.w(a + 2 * i) for i in range(28 * 18)]).reshape(28, 18)
    base, cheio, fundo = (le(a) for a in (0x714FE, 0x718EE, 0x71CDE))
    a = R.l(0x7490); passos = []
    while p[a] < 0x80: passos.append((p[a], p[a + 1])); a += 2                                    # (coluna, linha) que a pena revela
    fim = base.copy()
    for c, l in passos: fim[l, c] = cheio[l, c]
    B, F, G = (pontos(m, T) for m in (base, fim, fundo)); n = 16; tira = colunas_a_tirar([F, G, G], 8, 140, n)
    def encolhe(P): return np.pad(np.delete(P, tira, 1), ((0, 0), (MARG, n - MARG)))
    MARG = 14                                                                                     # o mapa encosta na frase, que comeca na coluna 20
    B, F, G = (em_tiles(encolhe(P)) for P in (B, F, G))
    # frase: 8 -> 7 pontos por letra
    t = R.l(0x7494); z = 0
    while p[t] == 0: t += 1; z += 1
    frase = []
    while p[t] < 0x80: frase.append(p[t] if p[t] < 0x7D else p[t] + 0x100); t += 1
    def letra(c):
        g = T[c]; u = np.nonzero(g.any(0))[0]
        if not len(u): return g[:, :7]
        k = min(range(8), key=lambda x: (min((g[:, x] != g[:, x - 1]).sum() if x else 9, (g[:, x] != g[:, x + 1]).sum() if x < 7 else 9) + (5 if not g[:, x].any() else 0), abs(x - 3)))
        return np.delete(g, k, 1)
    f = np.concatenate([letra(c) for c in frase], 1); f = em_tiles(np.pad(f, ((0, 0), (0, -f.shape[1] % 8))))[0]
    cod = [N.poe(x, PAL_LETRA) for x in f]; assert all(c - TX0 < 0x80 for c in cod)
    def monta(P, pal, vazio): return np.array([[vazio if vazio is not None and not c.any() else N.poe(c, pal) for c in l] for l in P])
    nb, nf, ng = monta(B, PAL_FRENTE, 0), monta(F, PAL_FRENTE, 0), monta(G, PAL_FUNDO, 0)
    # a pena passa pelas celulas novas na ordem das antigas
    dx = 16 / 18; ordem = lambda c, l: min(range(len(passos)), key=lambda i: abs(passos[i][0] * dx + 1 - c) + abs(passos[i][1] - l))
    cel = sorted(((ordem(c, l), l, c) for l, c in zip(*np.nonzero(nb != nf))))
    e = LIVRE; end = {}
    for nome, m in (('base', nb), ('cheio', nf), ('fundo', ng)): end[nome] = e; palavras(p, e, m.ravel()); e += 2 * m.size
    end['pena'] = e; s = b''.join(bytes([c, l]) for _, l, c in cel) + b'\xff\xff'; p[e:e + len(s)] = s; e += len(s)
    s = bytes(z) + bytes(c - TX0 for c in cod) + b'\xff'; o = R.l(0x7494); assert len(s) <= z + len(frase) + 1
    p[o:o + len(s)] = s                                                                           # no lugar da original: o objeto da pena suja a parte alta desse ponteiro
    end['fim'] = e
    struct.pack_into('>III', p, 0x7490, end['pena'], o, end['base'])
    return N, end


def biografia(R, p, T, nome=2, xs=177, xf=271):
    """AX-BATTLER: as linhas do nome andam 2 colunas; a historia e' redesenhada entre xs e xf, ao lado do punho; as cortinas acompanham"""
    a = 0x6D5AE; F = np.zeros((32, 64), int); pos = []
    for _ in range(4):
        o, m, d, a = bloco(R, a); pag, l, c = o >> 12, (o & 0xFFF) >> 7, (o & 0x7F) >> 1; pos.append((pag, l, c, m.shape, d))
        if pag == 0: F[l:l + m.shape[0], c:c + m.shape[1]] = m
    cort = [[R.w(0x364EE + 6 * i + 2 * k) for k in range(3)] for i in range(3)]; liso = 0x1780
    for i, (o, r, c) in enumerate(cort[:2]):
        l, k = slice(o >> 7, (o >> 7) + r + 1), (o & 0x7F) >> 1; F[l, k - nome:k - nome + c + 1] = F[l, k:k + c + 1].copy(); F[l, k - nome + c + 1:k + c + 1] = liso
        palavras(p, 0x364EE + 6 * i, [o - 2 * nome])
    o, r, c = cort[2]; l, k = o >> 7, (o & 0x7F) >> 1; L = F[l:l + r + 1, k:k + c + 1]; meus = list(range(TX1, TX1 + 64)); P = pontos(L, T); f0 = T[liso][0, 0]
    tinta = P != f0; ys = np.nonzero(tinta.any(1))[0]; meio = min(range(ys[0] + 8, ys[-1] - 8), key=lambda y: tinta[y].sum()); Q = np.full_like(P, f0)
    for faixa in (slice(0, meio), slice(meio, None)):
        x = np.nonzero(tinta[faixa].any(0))[0]; q = P[faixa, x[0]:x[-1] + 1]; n = q.shape[1] - (xf - xs)
        if n > 0: q = np.delete(q, colunas_a_tirar([q], 1, q.shape[1] - 1, n), 1)
        e = xs - 8 * (k - 1); Q[faixa, e:e + q.shape[1]] = q
    F[l:l + r + 1, k + c] = liso; feitos = {T[liso].tobytes(): liso}; Q = em_tiles(Q); novo = np.zeros_like(L)
    for i, _ in np.ndenumerate(novo):
        b = Q[i].tobytes()
        if b not in feitos: feitos[b] = meus.pop(0); T[feitos[b]] = Q[i]
        novo[i] = feitos[b]
    F[l:l + r + 1, k - 1:k + c] = novo; palavras(p, 0x364EE + 12, [o - 2])
    for pag, l, c, (r, w), d in pos:
        if pag == 0: palavras(p, d, F[l:l + r, c:c + w].ravel())


def encolhe(a, sx, sy):
    """reduz por area; pen 2 (contorno branco) ganha de pen 1 quando ocupa um terco do ponto"""
    h, w = a.shape; H, W = max(1, int(round(h * sy))), max(1, int(round(w * sx))); K = 8
    b = a[(np.arange(H * K) + .5).__mul__(h / (H * K)).astype(int)][:, (np.arange(W * K) + .5).__mul__(w / (W * K)).astype(int)].reshape(H, K, W, K)
    t = (b > 0).mean((1, 3)); q = (b == 2).mean((1, 3)); return np.where(t < .5, 0, np.where(q >= .36, 2, 1)).astype(np.uint8)


def x_titulo(x): return (x * ESC >> 8) + 159 + 184 - ((159 + 184) * ESC >> 8)


def titulo(R):
    """quadros novos: 8 letras x niveis, a palavra parada em pedacos e a sombra; e a tabela por zoom"""
    q = []; med = {}
    for n in LETRAS:
        a = R.quadro(n)
        for k, z in enumerate(NIVEIS): r = encolhe(a, ESC / 256 * (1 - z / 64), 32 / (32 + z)); med[n - 1046, k] = r.shape; q.append(r)
    k0 = NIVEIS.index(REPOUSO); L = [q[i * len(NIVEIS) + k0] for i in QUAL]; xs = [x_titulo(x) for x in X_REPOUSO]
    # palavras prontas: letra a letra, passam do limite de sprites por linha. GOL, DEN, e GOLDENAX em dois pedacos (o ultimo E fica solto)
    P = np.zeros((L[0].shape[0], 256), np.uint8); b = xs[0]; fim = 224; pos = [xs[0], xs[3], xs[0], xs[0] + 96, xs[8]]
    def junta(g):
        P[:] = 0
        for x, l in zip(xs[g], L[g]): r = P[:l.shape[0], x - b:x - b + l.shape[1]]; np.copyto(r, l, where=l > 0)
        return P.copy()
    for g, c in ((slice(0, 3), slice(0, xs[2] - b + L[2].shape[1])), (slice(3, 6), slice(xs[3] - b, xs[5] - b + L[5].shape[1])), (slice(0, 8), slice(0, 96)), (slice(0, 8), slice(96, fim))): q.append(junta(g)[:, c])
    q.append(np.minimum(encolhe(R.quadro(SOMBRA), ESC / 256, 1), 1))
    # por zoom: quadro novo da letra e quanto o x muda para o centro ficar no lugar
    tab = []
    for z in range(32): k = min(range(len(NIVEIS)), key=lambda i: (abs(NIVEIS[i] - z), i)); tab += [k, int(round(53 * ESC / 256 * (NIVEIS[k] - z) / 64 / 2))]
    return q, tab, pos


def gera(R, T, n0):
    """T e' alterado aqui; devolve (tiles do banco 4, quadros novos, apelidos, remendos na ROM do 68000, constantes para o montador)"""
    o = bytes(R.p); p = bytearray(o); Z = T.copy()
    N, end = mapa(R, p, Z); aviso(R, p, T); biografia(R, p, T); q, tab, xs = titulo(R)
    e = end['fim']; end['pal'] = e; v = [len(N.pal)] + [x for g, s in N.pal.items() for x in (g * 16, s * 16)]; palavras(p, e, v); e += 2 * len(v)
    end['zoom'] = e; palavras(p, e, tab); e += 2 * len(tab); d = [i for i in range(len(p)) if p[i] != o[i]]; rem = []
    for i in d:
        if rem and i - rem[-1][0] - len(rem[-1][1]) < 16: a, b = rem[-1]; rem[-1] = (a, bytes(p[a:i + 1]))
        else: rem.append((i, bytes(p[i:i + 1])))
    assert len(NIVEIS) == 7; r = NIVEIS.index(REPOUSO); L = len(LETRAS) * len(NIVEIS)
    apel = {n: n0 + k * len(NIVEIS) + r for k, n in enumerate(LETRAS)}; apel[SOMBRA] = n0 + L + 4
    snes = lambda a: 0xC80000 + a                                                                 # a ROM do 68000 fica nos bancos C8-CF
    return N.t, q, apel, rem, dict(QLETRA=n0, QPLACA=n0 + L, QSOMBRA=n0 + L + 4, QULT=n0 + 4 * len(NIVEIS) + r, **{f'XPL{i}': x & 511 for i, x in enumerate(xs)}, PDE=PAL_BIO * 16, PPARA=PAL_NOVA * 16, ESCX=ESC, SOMAX=159 + 184 - ((159 + 184) * ESC >> 8),
        TZOOM=snes(end['zoom']), TPALM=snes(end['pal']), MAPAF=end['fundo'] & 0xFFFF, MAPAC=end['cheio'] & 0xFFFF, MAPAB=LIVRE >> 16, TXF=TX0)
