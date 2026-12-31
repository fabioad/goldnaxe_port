#!/usr/bin/env python3
"""Escolhe, para cada caractere da camada de texto (3bpp, 7 cores), os 3 pens que o representam no BG3 do SNES (2bpp).
Entrada: contagem de uso (caractere, paleta, cores) observada no original; saida: dados/texto_trios.json"""
import sys, pickle, json, itertools, collections, os
import numpy as np
AQUI = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, AQUI + '/../../tools')
from s16_gfx import System16B
U = pickle.load(open(sys.argv[1], 'rb')); D = sys.argv[2]
T = System16B({n: open(f'{D}/{n}.bin', 'rb').read() for n in ('tiles', 'sprites')}).tiles[:512]
H = np.array([[np.count_nonzero(T[c] == p) for p in range(8)] for c in range(512)])


def rgb(w): return np.array([(w & 15) << 1 | w >> 12 & 1, (w >> 4 & 15) << 1 | w >> 13 & 1, (w >> 8 & 15) << 1 | w >> 14 & 1], float) * [1, 1.4, .8]


porc = collections.defaultdict(lambda: collections.Counter())
for (c, p, co), n in U.items(): porc[c][(p, co)] += n
TRI = list(itertools.combinations(range(1, 8), 3)); PE = {}


def mapa(co, t):
    k = (co, t)
    if k not in PE:
        C = [rgb(x) for x in co]; m = []
        for p in range(1, 8): d = [np.sum((C[p - 1] - C[q - 1]) ** 2) if p != q else 0 for q in t]; j = int(np.argmin(d)); m.append((j, d[j]))
        PE[k] = m
    return PE[k]


def erro(c, t):
    e = 0
    for (p, co), n in porc[c].items(): m = mapa(co, t); e += min(n, 200) * sum(H[c, q] * m[q - 1][1] for q in range(1, 8))
    return e


grupos = collections.defaultdict(list)
for c in porc: grupos[max(porc[c], key=porc[c].get)[1]].append(c)       # mesmo conjunto de cores = mesma tela
# junta grupos em que so muda uma cor (piscas)
chave = {}
for c in porc: p = max(porc[c], key=lambda k: porc[c][k]); chave[c] = (p[0], p[1][0], p[1][1])
grupos = collections.defaultdict(list)
for c, k in chave.items(): grupos[k].append(c)
trio = [0] * 512; pens = [[0] * 8 for _ in range(512)]; usados = []
for k, cs in grupos.items():
    E = {c: [erro(c, t) for t in TRI] for c in cs}; tot = lambda S: sum(min(E[c][i] for i in S) for c in cs)
    S = []
    while len(S) < 3:
        i = min(range(len(TRI)), key=lambda i: tot(S + [i])); a, b = tot(S) if S else 1e18, tot(S + [i])
        if S and (a - b < .25 * (tot(S[:1]) + 1)): break
        S.append(i)
        if b == 0: break
    print(k, len(cs), [TRI[i] for i in S], 'erro', round(tot(S)))
    for c in cs:
        i = min(S, key=lambda i: E[c][i]); co = max(porc[c], key=porc[c].get)[1]; trio[c] = i; m = mapa(co, TRI[i]); pens[c] = [0] + [m[q][0] + 1 for q in range(7)]
for c in range(512):
    if c not in porc:                                                    # nunca visto: usa os pens presentes
        ps = [p for p in range(1, 8) if H[c, p]][:3]; t = min(TRI, key=lambda t: -len(set(t) & set(ps))) if ps else TRI[0]; trio[c] = TRI.index(t); pens[c] = [0] + [t.index(p) + 1 if p in t else 1 + p % 3 for p in range(1, 8)]
json.dump({'trios': TRI, 'trio': trio, 'pens': pens}, open(AQUI + '/../dados/texto_trios.json', 'w'))
