#!/usr/bin/env python3
"""Extrai tiles, cenarios, quadros, animacoes e tabelas de Golden Axe para diretorios separados por tela.

Uso: ga_extrai.py CAPTURAS SAIDA [tiles|quadros|telas|modulos|tabelas ...]

CAPTURAS e' a saida de ga_captura.lua (um subdiretorio por execucao). Toda imagem e' montada a partir da
ROM; as capturas dizem apenas quais tiles, paletas, objetos e scripts cada tela usa.
"""
import collections, csv, glob, json, os, struct, sys
import numpy as np
from PIL import Image
from ga_dados import Rom, pinta, COPIA_ANTIGA, N_QUADROS
import ga_modulos as M

CAP, OUT = sys.argv[1], sys.argv[2]
FASES = sys.argv[3:] or ['tiles', 'quadros', 'telas', 'modulos', 'tabelas']
R = Rom(); S = R.s16; T = S.tiles
CINZA = np.array([[i * 36] * 3 for i in range(8)], np.uint8)
BANCO_FASE = [R.b(0x2A50 + i) for i in range(6)]


def cam(*p):
    q = os.path.join(OUT, *p); os.makedirs(os.path.dirname(q), exist_ok=True); return q


def grava_csv(caminho, cab, linhas):
    with open(caminho, 'w', newline='') as f:
        w = csv.writer(f); w.writerow(cab); w.writerows(linhas)


def grava_json(caminho, o):
    with open(caminho, 'w') as f:
        json.dump(o, f, ensure_ascii=False, indent=1)


def rgb(words):
    return R.rgb(words)


# ------------------------------------------------------------------ camadas de tiles (vetorizado)
def codigo_real(dado, b1):
    c = dado & 0x1FFF
    return np.where(c >= 4096, b1 * 4096 + (c & 4095), c)


def camada(est, kind):
    """dado de tile por pixel visivel (224x320) e coordenadas de mundo do canto esquerdo da linha 0"""
    tr = np.frombuffer(est['textram'], '>u2').astype(np.int64); tl = np.frombuffer(est['tileram'], '>u2').astype(np.int64)
    dado = np.zeros((224, 320), np.int64); px = np.zeros((224, 320), np.int64); py = np.zeros((224, 320), np.int64)
    xs = np.arange(320); canto = None
    lin = S._rowmap(tr, kind)
    for y in range(224):
        ex, ey, pg, cols = lin[y // 8]
        if cols is None:
            ex = np.full(320, ex); ey = np.full(320, ey); pg = np.full(320, pg)
        else:
            c = np.array(cols)[(xs + 8) // 16]; ex, ey, pg = c[:, 0], c[:, 1], c[:, 2]
        vy = (y + ey) & 0x1FF; vx = (xs + ex) & 0x3FF
        pag = (pg >> (4 * ((vx >> 9) + 2 * (vy >> 8)))) & 15
        dado[y] = tl[pag * 2048 + ((vy >> 3) & 31) * 64 + ((vx >> 3) & 63)]
        px[y] = vx & 7; py[y] = vy & 7
        if y == 0:
            canto = (int(pag[0]), int(vx[0] & 511), int(vy[0]))
    return dado, px, py, canto


def le_estado(base):
    return {k: open(f'{base}_{k}.bin', 'rb').read() for k in ('paletteram', 'textram', 'tileram', 'sprites')}


def folha(tiles, pals, larg=32, escala=2):
    """tiles: lista de codigos; pals: lista de paletas 8x3"""
    n = len(tiles); h = (n + larg - 1) // larg
    im = np.zeros((max(h, 1) * 8, larg * 8, 3), np.uint8)
    for i, (c, p) in enumerate(zip(tiles, pals)):
        y, x = i // larg * 8, i % larg * 8
        im[y:y + 8, x:x + 8] = p[T[c]]
    im = Image.fromarray(im)
    return im.resize((im.width * escala, im.height * escala), Image.NEAREST)


def bytes_tile(c):
    r = R.reg['tiles']; n = len(r) // 3
    return b''.join(r[p * n + c * 8:p * n + c * 8 + 8] for p in range(3))


# ------------------------------------------------------------------ animacoes
def quadro_rgba(q, pal, flags=0):
    a = R.quadro(q)
    if flags & 1: a = a[:, ::-1]
    if flags & 2: a = a[::-1]
    return pinta(a, pal)


def cola(tela, im, x, y):
    h, w = im.shape[:2]
    a = im[..., 3] > 0
    tela[y:y + h, x:x + w][a] = im[a]


def monta(passos, pal, ac=None, pal_ac=None, frente=True):
    """lista de imagens RGBA do mesmo tamanho, com ancora comum (centro em X, base em Y), e a ancora"""
    pecas = []
    for i, p in enumerate(passos):
        l = []
        im = quadro_rgba(p['quadro'], pal, p.get('flags', 0))
        l.append((im, p['dx'] - im.shape[1] // 2, p['dy'] - im.shape[0]))
        if ac and ac[i]['quadro']:
            b = quadro_rgba(ac[i]['quadro'], pal_ac, ac[i]['flip'])
            it = (b, p['dx'] + ac[i]['dx'] - b.shape[1] // 2, p['dy'] + ac[i]['dy'] - b.shape[0])
            l = l + [it] if frente else [it] + l
        pecas.append(l)
    x0 = min(q[1] for l in pecas for q in l); y0 = min(q[2] for l in pecas for q in l)
    x1 = max(q[1] + q[0].shape[1] for l in pecas for q in l); y1 = max(q[2] + q[0].shape[0] for l in pecas for q in l)
    out = []
    for l in pecas:
        c = np.zeros((y1 - y0, x1 - x0, 4), np.uint8)
        for im, x, y in l: cola(c, im, x - x0, y - y0)
        out.append(c)
    return out, (-x0, -y0)


def gif(caminho, quadros, durs, escala=2):
    """GIF com fundo transparente; duracoes em quadros de 1/60 s"""
    ims = []
    for q in quadros:
        im = Image.fromarray(q).resize((q.shape[1] * escala, q.shape[0] * escala), Image.NEAREST)
        a = np.asarray(im)
        cores, inv = np.unique(a.reshape(-1, 4), axis=0, return_inverse=True)
        pal = []; mapa = np.zeros(len(cores), np.uint8); k = 1
        for i, c in enumerate(cores):
            if c[3] == 0: mapa[i] = 0
            else: mapa[i] = min(k, 255); pal += [int(v) for v in c[:3]]; k += 1
        g = Image.fromarray(mapa[inv.reshape(-1)].reshape(a.shape[:2]), 'P')
        g.putpalette(([255, 0, 255] + pal + [0] * 768)[:768]); ims.append(g)
    ms = [max(20, round(d * 1000 / 60 / 10) * 10) for d in durs]
    ims[0].save(caminho, save_all=True, append_images=ims[1:], duration=ms, loop=0, disposal=2, transparency=0, optimize=False)


def tira(caminho, quadros):
    """todos os passos lado a lado, com fundo transparente"""
    w = sum(q.shape[1] + 4 for q in quadros); h = max(q.shape[0] for q in quadros)
    c = np.zeros((h, w, 4), np.uint8); x = 0
    for q in quadros:
        c[:q.shape[0], x:x + q.shape[1]] = q; x += q.shape[1] + 4
    Image.fromarray(c).save(caminho)


# ------------------------------------------------------------------ objetos vistos em cada tela
VISTOS = collections.Counter()      # (tela, fase, bonus, handler, script, paleta, quadro) -> contagem
for f in sorted(glob.glob(f'{CAP}/*/objetos.tsv')):
    for L in open(f):
        t, fa, b, h, s, p, q, k, n = L.rstrip().split('\t')
        if t == 'boot': continue
        t = 'bonus' if t == 'fase' and b != '0' else t
        VISTOS[(t, int(fa), int(h, 16), int(s, 16), int(p, 16), int(q))] += int(n)


def le_scripts():
    """scripts achados pela varredura de referencias (scripts.tsv) mais os vistos em execucao"""
    achados = {}
    for L in open(f'{CAP}/scripts.tsv'):
        a, tam = L.split(); achados[int(a, 16)] = int(tam)
    return achados


SCR = le_scripts()


def passos(a):
    return R.script(a, SCR[a])


# paleta da arma dos jogadores, constante no codigo ($D3F0, $10CD6, $144B2)
PAL_ARMA = {'ax_battler': 0x16, 'tyris_flare': 0x16, 'gilius_thunderhead': 0x17}
REJEITADOS = set()


def acoplado(a, n):
    """arma, cavaleiro ou rastro (quadro anterior em outra cor). A lista nao tem marca propria: quando o
    objeto nao usa o segundo slot, ali comeca o script seguinte ou outra tabela"""
    if SCR[a] != 12: return None
    if a + 2 + 12 * n in SCR or a in (0xA0AC, 0xA35C, 0x3626E):
        REJEITADOS.add(a); return None
    return R.acoplado(a, n)


# paletas mais usadas por script, por manipulador e por modulo
PAL_SCR, PAL_MOD = collections.defaultdict(collections.Counter), collections.defaultdict(collections.Counter)
QPAL = collections.defaultdict(collections.Counter)
PISCA = {0, 0x97}
for (t, fa, h, s, p, q), n in VISTOS.items():
    if p in PISCA or p >= 0x9C: continue
    QPAL[q][p] += n
    if s in SCR and h not in (0xAEE2, 0xAF40):
        if any(x['quadro'] == q for x in passos(s)): PAL_SCR[s][p] += n
        m = M.de(s)
        if m: PAL_MOD[m[2:4]][p] += n
ARMA_PAL = {q: c.most_common(1)[0][0] for q, c in QPAL.items()}


QUADROS_DA_PAL = collections.defaultdict(set)
for _q, _c in QPAL.items():
    for _p in _c: QUADROS_DA_PAL[_p].add(_q)


def variantes():
    """(inicio, paleta) de cada maquina de estados: os scripts vem logo depois da tabela. Vale a paleta vista em
    execucao; sem ela, a que o inicializador da variante grava em +$B ($1D7C pp $000B)"""
    os.environ['GA_CAP'] = CAP
    import ga_rastreio as T
    ts = sorted(t for t, v in T.tabs.items() if len(v) >= 26 and t >= 0xD3FE); ts = [t for i, t in enumerate(ts) if not i or t - ts[i - 1] > 0x200]
    out = []
    for i, t in enumerate(ts):
        fim = ts[i + 1] if i + 1 < len(ts) else 0x37000; ini = ts[i - 1] if i else 0xD3FE
        c = collections.Counter()
        for b in SCR:
            if t < b < fim and M.de(b) == M.de(t): c.update({p: n for p, n in PAL_SCR.get(b, {}).items() if p not in (0x72, 0x74, 0x75)})   # tirando os lampejos e a terra
        dup = '_montad' in (M.de(t) or ('',) * 4)[3]      # nos jogadores montados quase nada foi visto: vale o codigo
        cod = [R.w(b + 2) & 255 for b in sorted(T.code) if ini < b < t and M.de(b) == M.de(t) and R.w(b) == 0x1D7C and R.w(b + 4) == 0xB and R.w(b + 2) & 255 not in (0, 0x72, 0x75, 0x13, 0x14, 0x15)]
        out.append((t, cod[-1] if cod and (dup or not c) else c.most_common(1)[0][0] if c else None))
    return out


VARIANTES = variantes()
CORPOS = {p for t, p in VARIANTES if p and '03_inimigos' in M.de(t)[2]}      # paletas de corpo de inimigo
PAL_JOGADOR = {'ax_battler': 0x13, 'tyris_flare': 0x14, 'gilius_thunderhead': 0x15}


def paleta_do_script(a):
    if PAL_SCR.get(a): return PAL_SCR[a].most_common(1)[0][0]
    v = [(t, p) for t, p in VARIANTES if t < a and M.de(t) == M.de(a)]
    if v and v[-1][1]:       # a paleta da variante vale se os quadros sao do mesmo corpo (numeros proximos dos ja vistos com ela)
        ja, meus = QUADROS_DA_PAL.get(v[-1][1], ()), [x['quadro'] for x in passos(a) if x['quadro']]
        if '03_inimigos' in M.de(a)[2] and any(p in CORPOS for q in meus for p in QPAL.get(q, ())): return v[-1][1]
        if ja and meus and min(abs(q - r) for q in meus for r in ja) <= 40: return v[-1][1]
    m = M.de(a); do_mod = PAL_MOD.get(m[2:4]) if m else None
    c = collections.Counter()
    for x in passos(a):      # primeiro as paletas ja vistas no mesmo modulo (os dois dragoes dividem os quadros)
        for p, n in QPAL.get(x['quadro'], {}).items():
            if do_mod and p in do_mod: c[p] += n
    if c:                    # entre elas, a do script visto mais perto na ROM (variantes de cor ficam em faixas seguidas)
        for _, b in sorted((abs(b - a), b) for b in SCR if PAL_SCR.get(b) and M.de(b) == m):
            p = PAL_SCR[b].most_common(1)[0][0]
            if p in c: return p
        return c.most_common(1)[0][0]
    if m:                    # senao, a do script visto no mesmo modulo com os quadros de numero mais proximo (o mesmo corpo em outra pose)
        meus = [x['quadro'] for x in passos(a) if x['quadro']]
        perto = sorted((min(abs(q - y['quadro']) for q in meus for y in passos(b) if y['quadro']), abs(b - a), b) for b in SCR
                       if PAL_SCR.get(b) and M.de(b) == m and any(y['quadro'] for y in passos(b))) if meus else []
        if perto and perto[0][0] <= 40: return PAL_SCR[perto[0][2]].most_common(1)[0][0]
    for x in passos(a):
        if QPAL.get(x['quadro']): c[QPAL[x['quadro']].most_common(1)[0][0]] += 1
    if c: return c.most_common(1)[0][0]
    m = M.de(a)
    if m and PAL_MOD[m[2:4]]: return PAL_MOD[m[2:4]].most_common(1)[0][0]
    return None


def exporta_script(a, pal, destino, nome, tira_png=True):
    ps = passos(a); ac = acoplado(a, len(ps))
    pal_ac = None
    if ac:
        c = collections.Counter(ARMA_PAL[x['quadro']] for x in ac if x['quadro'] in ARMA_PAL)
        quem = next((v for k, v in PAL_ARMA.items() if k in M.de(a)[2] and '_a_pe' in M.de(a)[3]), None) if M.de(a) else None
        def cor(b):
            k = collections.Counter(ARMA_PAL[x['quadro']] for x in (acoplado(b, len(passos(b))) or []) if x['quadro'] in ARMA_PAL)
            return k.most_common(1)[0][0] if k else None
        if '_montad' in (M.de(a) or ('',) * 4)[3]: quem = next((v for k, v in PAL_JOGADOR.items() if k in M.de(a)[2]), None)
        if '04_montarias' in (M.de(a) or ('',) * 3)[2] and not PAL_SCR.get(a):   # cavaleiro nao visto nesta pose: cor do script visto mais perto
            for _, b in sorted((abs(b - a), b) for b in SCR if PAL_SCR.get(b) and SCR[b] == 12 and M.de(b) == M.de(a)):
                quem = quem or cor(b)
                if quem: break
        if quem: pal_ac = quem
        elif c: pal_ac = c.most_common(1)[0][0]
        else: ac = None if not any(x['quadro'] for x in ac) else ac
        if ac and pal_ac is None: pal_ac = pal
    p = R.paleta_sprite(pal) if pal is not None else np.array([[i * 17] * 3 for i in range(16)], np.uint8)
    ims, anc = monta(ps, p, ac, R.paleta_sprite(pal_ac) if pal_ac is not None else None)
    os.makedirs(destino, exist_ok=True)
    gif(f'{destino}/{nome}.gif', ims, [x['dur'] for x in ps])
    if tira_png and len(ims) > 1: tira(f'{destino}/{nome}.png', ims)
    return dict(endereco=f'${a:05X}', formato=SCR[a], interpretador={12: '$BD66', 8: '$BE34', 4: '$871E', 2: '$7F7A'}[SCR[a]], paleta=pal,
                paleta_acoplada=pal_ac if ac else None, ancora=anc, passos=ps, acoplado=ac)


# ================================================================== etapas
def etapa_tiles():
    """folha dos 16384 tiles, em cinza, por banco de 4096"""
    for b in range(4):
        c = list(range(b * 4096, b * 4096 + 4096))
        folha(c, [CINZA] * 4096, 64, 2).save(cam('06_motor/tiles', f'tiles_banco{b}_{b * 4096:05d}.png'))
    open(cam('06_motor/tiles', 'tiles_3bpp.bin'), 'wb').write(R.reg['tiles'])


def etapa_quadros():
    """os 1177 quadros de sprite, um PNG por quadro, mais folhas de consulta e paletas"""
    linhas = []; ims = []
    for q in range(N_QUADROS):
        cab, end, h, pitch = R.quadro_info(q)
        p = QPAL[q].most_common(1)[0][0] if q in QPAL else None
        a = R.quadro(q)
        pal = R.paleta_sprite(p) if p is not None else np.array([[i * 17] * 3 for i in range(16)], np.uint8)
        im = Image.fromarray(pinta(a, pal)); ims.append(im)
        im.save(cam('06_motor/sprites/quadros', f'quadro_{q:04d}.png'))
        linhas.append([q, f'${0x61320 + q * 6:05X}', f'${cab:05X}', f'${end:06X}', a.shape[1], h, pitch, '' if p is None else f'${p:02X}',
                       ' '.join(f'${x:02X}' for x in sorted(QPAL.get(q, ())))])
    grava_csv(cam('06_motor/sprites', 'quadros.csv'), ['quadro', 'entrada', 'cabecalho', 'pixels', 'largura', 'altura', 'pitch', 'paleta_usada', 'paletas_vistas'], linhas)
    from PIL import ImageDraw
    for f in range(0, N_QUADROS, 200):
        W = Image.new('RGB', (20 * 92, 10 * 100), (52, 56, 72)); d = ImageDraw.Draw(W)
        for i, im in enumerate(ims[f:f + 200]):
            t = im.copy(); t.thumbnail((88, 84)); x, y = i % 20 * 92, i // 20 * 100
            W.paste(t, (x + 2, y + 13), t); d.text((x + 2, y), str(f + i), fill=(255, 255, 120))
        W.save(cam('06_motor/sprites', f'folha_{f:04d}.png'))
    n = 0x9C; W = Image.new('RGB', (16 * 16 + 40, n * 12)); d = ImageDraw.Draw(W); lp = []
    for i in range(n):
        p = R.paleta_sprite(i); d.text((2, i * 12), f'{i:02X}', fill=(255, 255, 255))
        for k in range(1, 15): d.rectangle((30 + k * 16, i * 12, 45 + k * 16, i * 12 + 11), fill=tuple(int(v) for v in p[k]))
        lp.append([f'${i:02X}', f'${0x37E04 + i * 28:05X}'] + [f'{R.w(0x37E04 + i * 28 + 2 * k):04X}' for k in range(14)])
    W.save(cam('06_motor/paletas', 'paletas_de_sprite.png'))
    grava_csv(cam('06_motor/paletas', 'paletas_de_sprite.csv'), ['paleta', 'endereco'] + [f'pen{k}' for k in range(1, 15)], lp)


def estados(tela, fase):
    out = []; vistos = set()
    for f in sorted(glob.glob(f'{CAP}/*/estados.tsv')):
        d = os.path.dirname(f)
        for L in open(f):
            tag, n, t, fa, b, cx, cy = L.rstrip().split('\t')
            t = 'bonus' if t == 'fase' and b != '0' else t
            if t != tela or (fase is not None and int(fa) != fase): continue
            out.append((f'{d}/{tag}', int(fa), int(b), int(cx, 16), int(cy, 16)))
    return out


def banco_de(tela, fase):
    if tela in ('fase', 'demo', 'bonus', 'game_over'): return BANCO_FASE[fase]
    if tela == 'titulo': return 3
    if tela == 'selecao' or tela == 'mapa' or tela == 'ranking': return 1
    return 1


def tiles_da_tela(tela, est, destino):
    """tiles visiveis em cada camada, cada um com a paleta mais clara em que apareceu"""
    melhor = {}; uso = collections.Counter()
    for base, fa, b, cx, cy in est:
        e = le_estado(base); pal = np.frombuffer(e['paletteram'], '>u2').reshape(-1, 8)
        b1 = banco_de(tela, fa)
        for kind, nome in ((0, 'frente'), (1, 'fundo')):
            d, _, _, _ = camada(e, kind)
            for v, n in zip(*np.unique(d, return_counts=True)):
                c = int(codigo_real(np.int64(v), b1)); cor = int(v >> 6) & 127
                if not T[c].any(): continue
                bri = int(rgb(pal[cor]).astype(int).sum()); k = (nome, c, cor)
                uso[k] += 1
                if k not in melhor or bri > melhor[k][0]: melhor[k] = (bri, pal[cor].copy())
        tx = np.frombuffer(e['textram'], '>u2')[:64 * 28].reshape(28, 64)[:, 24:]
        for v in np.unique(tx):
            c = int(v) & 511; cor = int(v >> 9) & 7
            if not v or not T[c].any(): continue
            bri = int(rgb(pal[cor]).astype(int).sum()); k = ('texto', c, cor); uso[k] += 1
            if k not in melhor or bri > melhor[k][0]: melhor[k] = (bri, pal[cor].copy())
    return grava_tiles(melhor, uso, destino)


def grava_tiles(melhor, uso, destino):
    linhas = []; tot = {}
    for nome in ('frente', 'fundo', 'texto'):
        ks = sorted(k for k in melhor if k[0] == nome)
        if not ks: continue
        os.makedirs(destino, exist_ok=True); tot[nome] = len(ks)
        folha([k[1] for k in ks], [rgb(melhor[k][1]) for k in ks]).save(f'{destino}/{nome}.png')
        for i, k in enumerate(ks):
            linhas.append([nome, i, k[1], k[1] // 4096, k[2], uso[k], ' '.join(f'{w:04X}' for w in melhor[k][1])])
    if linhas:
        grava_csv(f'{destino}/tiles.csv', ['camada', 'posicao_na_folha', 'tile', 'banco', 'paleta_de_tile', 'estados_ou_usos', 'cores'], linhas)
        cods = sorted({l[2] for l in linhas})
        open(f'{destino}/tiles_3bpp.bin', 'wb').write(b''.join(bytes_tile(c) for c in cods))
        with open(f'{destino}/tiles_3bpp_ordem.txt', 'w') as f: f.write('\n'.join(map(str, cods)) + '\n')
    return tot


def cenario_da_fase(fase, est, dest):
    """camadas completas da fase, da ROM, com as tres paletas de trecho"""
    ini, fim, fl = R.fase_tilemap(fase); b1 = BANCO_FASE[fase]
    # paletas estaveis (as tres mais frequentes, na ordem da camera) e janelas vistas de cada camada
    L = []
    for base, fa, b, cx, cy in est:
        e = le_estado(base); L.append((cx, e['paletteram'][128:2048], e))
    top = [p for p, _ in collections.Counter(p for _, p, _ in L).most_common(3)]
    top.sort(key=lambda p: min(cx for cx, q, _ in L if q == p))
    lim = [min(cx for cx, q, _ in L if q == p) for p in top]
    pals = [np.frombuffer(bytes(128) + p, '>u2').reshape(128, 8) for p in top]
    melhor = {}; uso = collections.Counter(); os.makedirs(f'{dest}/cenario', exist_ok=True); cortes = {}
    for kind, nome in ((0, 'frente'), (1, 'fundo')):
        hi = np.frombuffer(fl[kind], np.uint8).astype(np.int64); lo = np.frombuffer(fl[2 + kind], np.uint8).astype(np.int64)
        d = (hi << 8 | lo).reshape(6, 32, 64)
        mapa = np.concatenate([np.concatenate([d[2 * c], d[2 * c + 1]], 0) for c in range(3)], 1)   # 64 linhas x 192 colunas
        px = T[codigo_real(mapa, b1)].transpose(0, 2, 1, 3).reshape(512, 1536)
        cor = np.repeat(np.repeat((mapa >> 6) & 127, 8, 0), 8, 1); ims = []
        for i, pal in enumerate(pals):
            im = np.zeros((512, 1536, 4), np.uint8); im[..., :3] = rgb(pal.reshape(-1)).reshape(128, 8, 3)[cor, px]
            im[..., 3] = np.where(px > 0, 255, 0) if kind == 0 else 255
            ims.append(im); Image.fromarray(im).save(f'{dest}/cenario/{nome}_paleta{i + 1}.png')
        # montagem: cada coluna com a paleta do trecho em que ela aparece na tela (votos das capturas, em ordem)
        votos = np.zeros((3, 1536))
        for _, p, e in L:
            if p not in top: continue
            _, _, _, (pag, x, y) = camada(e, kind)
            if 6 * kind <= pag < 6 * kind + 6: x += (pag - 6 * kind) // 2 * 512; votos[top.index(p), x:x + 320] += 1
        ac = np.concatenate([np.zeros((3, 1)), votos.cumsum(1)], 1)
        _, c1, c2 = max((ac[0, i] + ac[1, j] - ac[1, i] + ac[2, -1] - ac[2, j], -i, -j) for i in range(0, 1537, 8) for j in range(i, 1537, 8))
        c1, c2 = -c1, -c2; cortes[nome] = [c1, c2]
        Image.fromarray(np.concatenate([ims[0][:, :c1], ims[1][:, c1:c2], ims[2][:, c2:]], 1)).save(f'{dest}/cenario/{nome}.png')
        for r in range(64):
            for c in range(192):
                i = 0 if c * 8 < c1 else 1 if c * 8 < c2 else 2
                cc, k7 = int(codigo_real(mapa[r, c], b1)), int(mapa[r, c] >> 6) & 127
                if T[cc].any():
                    k = (nome, cc, k7); uso[k] += 1
                    melhor.setdefault(k, (0, pals[i][k7].copy()))
        grava_csv(f'{dest}/cenario/{nome}_tilemap.csv', [f'c{i}' for i in range(192)], [[f'{v:04X}' for v in l] for l in mapa])
    alt, fim_a = R.rle_alto(R.l(0x2A3C + 4 * fase), 0x3000)
    open(f'{dest}/cenario/mapa_de_alturas.bin', 'wb').write(alt)
    grava_csv(f'{dest}/cenario/paletas_de_tile.csv', ['trecho', 'camera_x_inicial', 'linha'] + [f'cor{k}' for k in range(8)],
              [[i + 1, f'${lim[i]:04X}', l] + [f'{v:04X}' for v in pals[i][l]] for i in range(3) for l in range(8, 128)])
    return dict(rom=f'${ini:05X}-${fim:05X}', alturas=f'${R.l(0x2A3C + 4 * fase):05X}-${fim_a:05X}', banco_de_tiles=b1,
                camera_x_em_que_a_paleta_foi_vista=[f'${v:04X}' for v in lim], coluna_px_de_troca_na_montagem=cortes), melhor, uso


def etapa_telas():
    resumo = []
    for dirn, tela, fase, titulo in M.TELAS:
        dest = os.path.join(OUT, '01_telas', dirn); os.makedirs(dest, exist_ok=True)
        est = estados(tela, fase)
        if tela == 'game_over': est = [e for e in est]
        if fase is not None:
            info, melhor, uso = cenario_da_fase(fase, est, dest)
            m2, u2 = {}, collections.Counter()
            for base, fa, b, cx, cy in est[::4]:   # camada de texto: vem das capturas
                e = le_estado(base); pal = np.frombuffer(e['paletteram'], '>u2').reshape(-1, 8)
                tx = np.frombuffer(e['textram'], '>u2')[:64 * 28].reshape(28, 64)[:, 24:]
                for v in np.unique(tx):
                    c = int(v) & 511; cor = int(v >> 9) & 7
                    if v and T[c].any():
                        k = ('texto', c, cor); uso[k] += 1; bri = int(rgb(pal[cor]).astype(int).sum())
                        if k not in melhor or bri > melhor[k][0]: melhor[k] = (bri, pal[cor].copy())
            tot = grava_tiles(melhor, uso, f'{dest}/tiles'); grava_json(f'{dest}/cenario/origem.json', info)
        else:
            tot = tiles_da_tela(tela, est, f'{dest}/tiles')
        # imagens de referencia do emulador, espacadas
        ref = est if len(est) <= 8 else [est[int(i * (len(est) - 1) / 7)] for i in range(8)]
        for i, e in enumerate(ref):
            os.makedirs(f'{dest}/referencia', exist_ok=True)
            Image.open(e[0] + '.png').convert('RGB').save(f'{dest}/referencia/{i:02d}.png')
        # animacoes: scripts e quadros vistos
        cont = collections.defaultdict(collections.Counter); solto = collections.defaultdict(collections.Counter)
        for (t, fa, h, s, p, q), n in VISTOS.items():
            if t != tela or (fase is not None and fa != fase): continue
            if p in PISCA or p >= 0x9C: continue
            if h in (0xAEE2, 0xAF40): continue        # ja desenhados junto do dono
            if s in SCR and any(x['quadro'] == q for x in passos(s)): cont[h][(s, p)] += n
            elif q: solto[h][(q, p)] += n
        lin = []; dados = {}
        for h in sorted(set(cont) | set(solto)):
            nome = M.OBJETOS.get(h, f'objeto_{h:05X}'); da = f'{dest}/animacoes/{nome}'
            for (s, p), n in sorted(cont[h].items()):
                if n < 2 and len(cont[h]) > 1: continue
                a = f'script_{s:05X}_pal{p:02X}'
                dados[f'{nome}/{a}'] = exporta_script(s, p, da, a)
                lin.append([nome, f'${h:05X}', a + '.gif', f'${s:05X}', SCR[s], len(passos(s)), f'${p:02X}', n])
            for (q, p), n in sorted(solto[h].items()):
                if n < 2 and len(solto[h]) > 1: continue
                os.makedirs(da, exist_ok=True)
                Image.fromarray(quadro_rgba(q, R.paleta_sprite(p))).save(f'{da}/quadro_{q:04d}_pal{p:02X}.png')
                lin.append([nome, f'${h:05X}', f'quadro_{q:04d}_pal{p:02X}.png', '', '', 1, f'${p:02X}', n])
        if lin:
            grava_csv(f'{dest}/animacoes/animacoes.csv', ['objeto', 'manipulador', 'arquivo', 'script', 'formato', 'passos', 'paleta', 'quadros_de_tela_vistos'], lin)
            grava_json(f'{dest}/animacoes/scripts.json', dados)
        resumo.append((dirn, tot, len([l for l in lin if l[3]]), len([l for l in lin if not l[3]]), len(est)))
        print(resumo[-1], flush=True)


def etapa_modulos():
    """todos os scripts de cada personagem, inimigo, montaria e do motor, vistos ou nao em execucao"""
    grupos = collections.defaultdict(list)
    for a in sorted(SCR):
        m = M.de(a)
        if m: grupos[(m[2], m[3])].append(a)
    for (d, nome), L in sorted(grupos.items()):
        if d.startswith('01_telas') and not d.endswith('fases_comum'): sub = f'{d}/animacoes/todos_os_scripts'
        else: sub = f'{d}/animacoes/{nome}'
        dados = {}; lin = []
        for a in L:
            p = paleta_do_script(a)
            arq = f'script_{a:05X}'
            r = exporta_script(a, p, os.path.join(OUT, sub), arq); dados[arq] = r
            lin.append([arq + '.gif', f'${a:05X}', SCR[a], len(r['passos']), sum(x['dur'] for x in r['passos']), '' if p is None else f'${p:02X}',
                        'sim' if PAL_SCR.get(a) else 'nao', ' '.join(str(x['quadro']) for x in r['passos'])])
        grava_csv(os.path.join(OUT, sub, 'scripts.csv'), ['arquivo', 'endereco', 'formato', 'passos', 'duracao_em_quadros', 'paleta', 'visto_em_execucao', 'quadros'], lin)
        grava_json(os.path.join(OUT, sub, 'scripts.json'), dados)
        print(sub, len(L), flush=True)


if __name__ == '__main__':
    for e in FASES:
        if e == 'tabelas': continue
        globals()['etapa_' + e]()
    print('listas acopladas recusadas:', ' '.join(f'{a:05X}' for a in sorted(REJEITADOS)))
