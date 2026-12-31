#!/usr/bin/env python3
"""Separa os sons do Golden Axe: gravacoes por comando, amostras uPD7759, partituras FM, instrumentos e driver Z80.

uso: GA_CAP=CAPTURAS python3 tools/ga_som.py GRAVACAO SAIDA
  GRAVACAO contem tudo.wav e sons.tsv, produzidos por tools/ga_sons.lua dentro do MAME.
"""
import bisect, csv, json, os, sys, collections
import numpy as np
from scipy.io import wavfile
from scipy.signal import resample_poly, correlate
from s16_romset import load_set

GRAV, SAIDA = sys.argv[1], sys.argv[2] + '/07_som'
REG = load_set()[1]
Z = bytes(REG['soundcpu'])
zw = lambda a: Z[a] | Z[a + 1] << 8

def grava(nome, taxa, x):
    os.makedirs(os.path.dirname(f'{SAIDA}/{nome}'), exist_ok=True)
    wavfile.write(f'{SAIDA}/{nome}', taxa, x.astype(np.int16))

# ---------------------------------------------------------------- uPD7759 (modo escravo, 640 kHz)
PASSO = [(0,0,1,2,3,5,7,10), (0,1,2,3,4,6,8,13), (0,1,2,4,5,7,10,15), (0,1,3,4,6,9,13,19), (0,2,3,5,8,11,15,23),
         (0,2,4,7,10,14,19,29), (0,3,5,8,12,16,22,33), (1,4,7,10,15,20,29,43), (1,4,8,13,18,25,35,53), (1,6,10,16,22,31,43,64),
         (2,7,12,19,27,37,51,76), (2,9,16,24,34,46,64,96), (3,11,19,29,41,57,79,117), (4,13,24,36,50,69,96,143),
         (4,16,29,44,62,85,118,175), (6,20,36,54,76,104,144,214)]
ESTADO = (-1, -1, 0, 0, 1, 2, 2, 3)

def upd7759(a):
    """Decodifica a partir do endereco a. Devolve (taxa, amostras, fim, blocos)."""
    ini = a; a += 5                        # $FF e quatro bytes sem uso no modo escravo
    trechos, blocos, taxas = [], [], collections.Counter()
    s = est = 0; valido = False
    while True:
        h = Z[a]; a += 1; t = h >> 6; n = (h & 0x3F) + 1
        if t == 0:
            if h == 0 and valido: blocos.append((a - 1 - ini, 'fim', 0, 0)); break
            trechos.append((None, 1024 * n)); s = est = 0; blocos.append((a - 1 - ini, 'silencio', 1024 * n, 0))
        elif t == 3: blocos.append((a - 1 - ini, 'repeticao (ignorada no modo escravo)', h & 7, 0))
        else:
            q = 256
            if t == 2: q = Z[a] + 1; a += 1
            v = []
            for i in range(q):
                b = Z[a + i // 2]; k = b >> 4 if i % 2 == 0 else b & 15
                s += PASSO[est][k & 7] * (-1 if k & 8 else 1); est = min(15, max(0, est + ESTADO[k & 7])); v.append(s)
            a += (q + 1) // 2; taxas[n] += q
            trechos.append((n, v)); blocos.append((a - 1 - ini, 'adpcm', n, q))
        valido |= h != 0
    n0 = taxas.most_common(1)[0][0]; taxa = 640000 // 4 // n0; out = []
    for n, v in trechos:                   # silencios e blocos de outra taxa sao levados para a taxa principal
        if n is None: out += [0] * round(v / (4 * n0))
        elif n == n0: out += v
        else: out += [v[min(len(v) - 1, int(i * n0 / n))] for i in range(round(len(v) * n / n0))]
    return taxa, np.clip(np.array(out) * 128, -32768, 32767), a, blocos, sorted(taxas)

# ---------------------------------------------------------------- partituras do driver FM
NOTAS = 'C C# D D# E F F# G G# A A# B'.split()
CMD = {0xE1: (1, 'multiplicador_de_duracao'), 0xE2: (1, 'sem_efeito'), 0xE0: (0, 'sem_efeito'), 0xE3: (0, 'sem_efeito'), 0xE4: (0, 'fim_do_canal'),
       0xE5: (0, 'modo_ruido_liga'), 0xE6: (2, 'envelope_de_volume (tabela $1058) e volume'), 0xE7: (1, 'vibrato (tabela $1060)'), 0xE8: (2, 'chama'),
       0xE9: (0, 'retorna'), 0xEA: (2, 'salta'), 0xEB: (1, 'transpoe_soma'), 0xEC: (4, 'repete (contador, vezes, endereco)'), 0xED: (0, 'modo_deslizamento_liga'),
       0xEE: (0, 'modo_deslizamento_desliga_com_ligadura'), 0xEF: (0, 'liga_bit3'), 0xF0: (0, 'desliga_bit3'), 0xF1: (1, 'instrumento'), 0xF2: (0, 'modo_ruido_desliga'),
       0xF3: (0, 'inicia_fade_out'), 0xF4: (0, 'ligadura'), 0xF5: (0, 'modo_percussao_liga'), 0xF6: (0, 'modo_percussao_desliga'), 0xF7: (2, 'escreve_registrador_de_operador'),
       0xF8: (0, 'fim_do_canal'), 0xF9: (0, 'fim_do_canal'), 0xFA: (0, 'fim_do_canal'), 0xFB: (0, 'fim_do_canal'), 0xFC: (1, 'sem_efeito'), 0xFD: (1, 'multiplicador_soma'), 0xFE: (1, 'escreve_F818')}
TRAT = {0xE0 + i: zw(0x882 + 2 * i) for i in range(31)}
CMD[0xED] = (0, 'modo_deslizamento_liga') if TRAT[0xED] == 0x948 else CMD[0xED]

def tecla(n):
    """codigo YM2151 (KC) da tabela $0D78 -> nome da nota"""
    kc = Z[0xD78 + n]; i = 'C# D D# . E F F# . G G# A . A# B C .'.split()[kc & 15]
    return f'{i}{(kc >> 4) + (i == "C")}'

def partitura(p):
    linhas, visto, fila = {}, set(), [(p, 0, 0, 0)]   # endereco, deslizamento, ruido, percussao
    while fila:
        a, sl, ru, pe = fila.pop()
        while a not in visto and a < 0x8000:
            visto.add(a); c = Z[a]; ini = a; a += 1
            if c < 0xE0:
                if pe: txt = f'percussao ${c:02X}, duracao {Z[a]}'; a += 1
                elif sl:
                    txt = f'pausa, duracao {Z[a + 1]}' if c == 0 else f'desliza {tecla(c - 1)} -> {tecla(Z[a] - 1)}, duracao {Z[a + 1]}'; a += 2
                elif c == 0: txt = f'pausa, duracao {Z[a]}'; a += 1
                else: txt = (f'ruido {c - 1}' if ru else f'nota {tecla(c - 1)}') + f', duracao {Z[a]}'; a += 1
                linhas[ini] = (a, txt); continue
            n, nome = CMD.get(c, (0, 'invalido')); arg = Z[a:a + n]; a += n
            if c in (0xE8, 0xEA): txt = f'{nome} ${zw(ini + 1):04X}'
            elif c == 0xEC: txt = f'repete (contador {arg[0]}, {arg[1]} vezes) ${zw(ini + 3):04X}'
            else: txt = f'{nome} {" ".join(map(str, arg))}'.strip()
            linhas[ini] = (a, txt)
            if c == 0xE5: ru = 1
            if c == 0xF2: ru = 0
            if c == 0xED: sl = 1
            if c == 0xEE: sl = 0
            if c == 0xF5: pe = 1
            if c == 0xF6: pe = 0
            if c in (0xE8, 0xEC): fila.append((zw(ini + 1 + 2 * (c == 0xEC)), sl, ru, pe))
            if c == 0xEA: a = zw(ini + 1)
            if c in (0xE4, 0xE9, 0xF8, 0xF9, 0xFA, 0xFB, 0xFF): break
    return linhas

def cabecalho(p):
    n = Z[p]; return [dict(marcas=Z[q], canal=Z[q + 1], tempo=Z[q + 2], dados=zw(q + 3), transposicao=Z[q + 5] - (Z[q + 5] >> 7 << 8), instrumento=Z[q + 7])
                      for q in range(p + 1, p + 1 + 9 * n, 9)]

# ---------------------------------------------------------------- quem toca cada comando no 68000
def usos():
    import ga_rastreio as T
    nome = {}
    try:
        for L in csv.DictReader(open(sys.argv[2] + '/06_motor/simbolos.csv')): nome[int(L['endereco'].strip('$'), 16)] = L['nome'], L.get('modulo', '')
    except (OSError, KeyError) as e: print('sem simbolos:', e)
    ord_ = sorted(T.code); pos = {a: i for i, a in enumerate(ord_)}; U = collections.defaultdict(list); indireto = []
    nomes = sorted(nome)
    def dono(a): return nome.get(nomes[bisect.bisect_right(nomes, a) - 1], ('?', '')) if nomes else ('?', '')
    toca = lambda a: T.w(a) in (0x4EB9, 0x4EF9) and T.l(a + 2) in (0x3616, 0x32B6) or T.w(a) == 0x6100 and a + 2 + T.sw(a + 2) in (0x3616, 0x32B6)
    ligado = set()
    for a in ord_:                          # segue D0 da carga imediata ate toca_som, inclusive por desvios
        o = T.w(a)
        if o & 0xFF00 == 0x7000: v = o & 255
        elif o in (0x103C, 0x303C): v = T.w(a + 2) & 255
        elif o == 0x203C: v = T.l(a + 2) & 255
        else: continue
        fila = [(a + T.code[a], 0)]; visto = set(); achou = False
        while fila and not achou:
            p, k = fila.pop()
            if p in visto or p not in T.code or k > 14: continue
            visto.add(p); q = T.w(p)
            if toca(p): achou = True; ligado.add(p); break
            if q == 0x4E75 or q & 0xF1C0 in (0x1000, 0x2000, 0x3000) and not q & 0x0E00 or q & 0xFF00 == 0x7000: continue
            if q & 0xF000 == 0x6000:
                d = q & 255; alvo = p + 2 + (T.sw(p + 2) if d == 0 else d - (d >> 7 << 8)); fila.append((alvo, k + 1))
                if q & 0xFF00 == 0x6000: continue
            if q in (0x4EF9, 0x4EB9): 
                if q == 0x4EF9: fila.append((T.l(p + 2), k + 1))
                continue
            fila.append((p + T.code[p], k + 1))
        if achou: U[v].append((a, *dono(a)))
    indireto = [(a, *dono(a)) for a in ord_ if toca(a) and a not in ligado]
    # sons guardados no objeto e tocados depois: +$3E (golpe, lido em $A938) e +$25 (aldeoes, lido em $9AF6) e +$78 (magias)
    for a in ord_:
        if T.w(a) == 0x1D7C and T.w(a + 4) in (0x3E, 0x25, 0x78) and 0x41 <= T.w(a + 2) <= 0xCC:
            if T.w(a + 4) == 0x25 and not 0x9000 <= a < 0xA400: continue
            U[T.w(a + 2)].append((a, *dono(a)))
    for t, n, r in ((0xA274, 16, 'tabela $0A274 (cena dos aldeoes)'), (0x2A30, 6, 'musica por fase, tabela $02A30'), (0x2A36, 6, 'musica de chefe por fase, tabela $02A36')):
        for i in range(n):
            if 0x41 <= T.r[t + i] <= 0xCC: U[T.r[t + i]].append((t + i, f'[{r}, entrada {i}]', ''))
    return U, indireto

def main():
    os.makedirs(SAIDA, exist_ok=True)
    taxa, W = wavfile.read(f'{GRAV}/tudo.wav'); W = W.astype(np.int32)
    seg = {int(c, 16): (float(i), float(f)) for c, i, f in (l.split() for l in open(f'{GRAV}/sons.tsv'))}
    U, ind = usos(); linhas = []
    amostras = {}
    for i in range(20):
        c = 0x41 + i; a = 0x10000 + Z[0xEB4 + i] * 0x4000 + zw(0xE8C + 2 * i)
        t, x, fim, bl, tx = upd7759(a); amostras[c] = (a, fim, t, x, tx)
        grava(f'amostras_adpcm/{c:02X}_decodificada_da_rom.wav', t, x)
        open(f'{SAIDA}/amostras_adpcm/{c:02X}_original.adpcm', 'wb').write(Z[a:fim])
    for c, (i, f) in sorted(seg.items()):
        x = W[int(i * taxa):int(f * taxa)]; m = np.abs(x if x.ndim == 1 else x).max(axis=1) if x.ndim > 1 else np.abs(x)
        q = np.nonzero(m > 24)[0]; pico = int(m.max()); r = dict(comando=f'${c:02X}')
        grp = 'amostras_adpcm' if c < 0x80 else 'percussao_fm' if c < 0x90 else 'efeitos_fm'
        if len(q):
            x = x[max(0, q[0] - 240):q[-1] + 2400]
            grava(f'{grp}/{c:02X}_gravada_no_mame.wav' if c < 0x80 else f'{grp}/{c:02X}.wav', taxa, x)
        r.update(grupo=grp, segundos=round(len(x) / taxa, 3) if len(q) else 0, pico=pico, cortado_pela_janela='sim' if len(q) and q[-1] > len(m) - 2400 else '')
        if c < 0x80:
            a, fim, t, y, tx = amostras[c]; r.update(endereco_na_rom=f'${a:05X}', bytes=fim - a, taxa_hz=t)
            g = resample_poly((x if x.ndim == 1 else x.sum(axis=1)).astype(float), 1, 6); d = resample_poly(y.astype(float), 8000, t) if t != 8000 else y.astype(float)
            # os relogios do Z80 e do uPD7759 deslizam ~0,2%: compara em janelas de 0,1 s, com folga de 20 ms em torno do ponto esperado
            k = 1.002; d = np.interp(np.arange(int(len(d) * k)) / k, np.arange(len(d)), d); z = correlate(g, d, 'full', 'fft'); des = int(np.abs(z).argmax()) - len(d) + 1; num = den = 0
            for j in range(0, len(d) - 800, 800):
                p = d[j:j + 800]; e = j + des; h = g[max(0, e - 160):max(0, e + 960)]
                if len(h) < 800 or np.linalg.norm(p) < 1000: continue
                v = correlate(h, p, 'valid'); n2 = np.sqrt(np.convolve(h * h, np.ones(800), 'valid')); w2 = float(p @ p)
                num += w2 * float(np.max(np.abs(v) / (n2 + 1e-9))) / np.sqrt(w2); den += w2
            r['correlacao_com_a_gravacao'] = round(float(num / den), 3) if den else ''
        linhas.append(r)
    # partituras
    feito = {c: r for c, r in ((int(r['comando'][1:], 16), r) for r in linhas)}
    for c in range(0x81, 0xCD):
        p = zw(0x37A + 2 * (c - 0x80))
        if p == 0x558 or not 1 <= Z[p] <= 14 or p < 0xF00: continue
        r = feito.setdefault(c, dict(comando=f'${c:02X}', grupo='musica' if c >= 0xC0 else '?'))
        cab = cabecalho(p); r.update(endereco_na_rom=f'${p:04X}', canais=len(cab), prioridade=Z[0x32B + c - 0x81] if c < 0xC0 else '')
        if c >= 0xC0: continue
        os.makedirs(f'{SAIDA}/partituras_fm', exist_ok=True)
        with open(f'{SAIDA}/partituras_fm/{c:02X}.txt', 'w') as f:
            f.write(f'Comando ${c:02X}, cabecalho em ${p:04X} do Z80, {len(cab)} canal(is)\n')
            for k, h in enumerate(cab):
                f.write(f'\ncanal {k}: YM2151 {h["canal"] & 7}, multiplicador de duracao {h["tempo"]}, dados ${h["dados"]:04X}, transposicao {h["transposicao"]}\n')
                for a, (b, t) in sorted(partitura(h['dados']).items()): f.write(f'  {a:04X}: {Z[a:b].hex(" "):<16} {t}\n')
    for c, r in feito.items():
        u = U.get(c, []); r['rotinas_que_tocam'] = '; '.join(sorted({n for _, n, _ in u})); r['chamadas'] = len(u)
    cols = 'comando grupo segundos pico cortado_pela_janela endereco_na_rom bytes taxa_hz correlacao_com_a_gravacao canais prioridade chamadas rotinas_que_tocam'.split()
    with open(f'{SAIDA}/comandos.csv', 'w', newline='') as f:
        w = csv.DictWriter(f, cols); w.writeheader(); w.writerows(feito[c] for c in sorted(feito))
    with open(f'{SAIDA}/chamadas_indiretas.csv', 'w', newline='') as f:
        w = csv.writer(f); w.writerow(['endereco', 'rotina', 'modulo']); w.writerows([f'${a:05X}', n, m] for a, n, m in ind)
    # instrumentos: 25 bytes, registradores dados pela tabela $0D4B
    n = (zw(0x10B2) - 0x10B2) // 2; regs = [Z[0xD4B + k] for k in range(25, 0, -1)]; os.makedirs(f'{SAIDA}/instrumentos_e_envelopes', exist_ok=True)
    with open(f'{SAIDA}/instrumentos_e_envelopes/instrumentos_ym2151.csv', 'w', newline='') as f:
        w = csv.writer(f); w.writerow(['instrumento', 'endereco'] + [f'reg_{v:02X}' for v in regs])
        for i in range(n): a = zw(0x10B2 + 2 * i); w.writerow([i + 1, f'${a:04X}'] + [f'{v:02X}' for v in Z[a:a + 25]])
    env = {}
    for nome, t, fim in (('envelopes_de_volume', 0x1058, 0x1060), ('vibratos', 0x1060, None)):
        fim = fim or zw(0x1060); env[nome] = {}
        for i in range((fim - t) // 2):
            a = zw(t + 2 * i); b = a
            while Z[b] not in (0xFC, 0xFD, 0xFE) and b - a < 128: b += 1
            env[nome][i + 1] = dict(endereco=f'${a:04X}', valores=[v - (v >> 7 << 8) for v in Z[a:b]], termina={0xFC: 'salta', 0xFD: 'recomeca', 0xFE: 'segura_o_ultimo'}.get(Z[b], '?'))
    json.dump(env, open(f'{SAIDA}/instrumentos_e_envelopes/envelopes.json', 'w'), indent=1)
    print(len(seg), 'gravados;', len(amostras), 'amostras;', n, 'instrumentos; indiretas', len(ind), '; sem chamada direta:', ' '.join(f'{c:02X}' for c in sorted(feito) if not U.get(c)))
    print('corr', [(r['comando'], r['correlacao_com_a_gravacao'], r['taxa_hz'], r['segundos']) for r in linhas if 'taxa_hz' in r]); print('cortados', [r['comando'] for r in linhas if r['cortado_pela_janela']], 'mudos', [r['comando'] for r in linhas if not r['segundos']])

if __name__ == '__main__': main()
