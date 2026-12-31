#!/usr/bin/env python3
"""Decodifica o programa 68000 de Golden Axe e faz as analises de fluxo usadas pelo tradutor (tradutor.py).

- OPS: endereco -> Op(mn, sz, operandos, tamanho), a partir do rastreio de tools/ga_rastreio.py
- viva[a]: flags e metades altas de registradores lidas depois da instrucao a
- ent[a]: o que se sabe de cada registrador A antes da instrucao a: (palavra alta, paridade, valor)
"""
import collections, os, re, sys
RAIZ = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..'))
sys.path.insert(0, RAIZ + '/tools')
import json
ENTRADAS = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'dados', 'entradas.json')   # rotinas vistas em execucao no MAME (tools/ga_captura.lua)
import ga_rastreio as T
import menu
T.r = menu.aplica(T.r)                                                   # menu do Start: codigo novo e desvios para ele
for a, (_, n) in menu.SALTOS.items():
    for b in range(a, a + n): T.code.pop(b, None)
    T.push(a)
for s in set(json.load(open(ENTRADAS))) | T.obs: T.push(s, True)
for p in range(0x33C8, 0x33DC, 2): T.push(p)                              # tabela de desvios das fichas
T.run()
ROM = bytes(T.r)
Op = collections.namedtuple('Op', 'a mn sz ops n')
REG = {f'd{i}': ('d', i) for i in range(8)} | {f'a{i}': ('a', i) for i in range(8)}


def opnd(s, mn):
    s = s.strip()
    if s in REG: return REG[s]
    if s in ('sr', 'ccr'): return (s,)
    if s[0] == '#':
        v = s[1:]; neg = v[0] == '-'; v = int(v.lstrip('-').lstrip('$'), 16); return ('#', -v if neg else v)
    m = re.fullmatch(r'\((a\d)\)\+', s)
    if m: return ('+', int(m[1][1]))
    m = re.fullmatch(r'-\((a\d)\)', s)
    if m: return ('-', int(m[1][1]))
    m = re.fullmatch(r'\((a\d)\)', s)
    if m: return ('m', int(m[1][1]), 0)
    m = re.fullmatch(r'(-?)\$([0-9a-f]+)\((a\d)\)', s)
    if m: return ('m', int(m[3][1]), int(m[2], 16) * (-1 if m[1] else 1))
    m = re.fullmatch(r'(?:(-?)\$([0-9a-f]+))?\((a\d), ([ad]\d)\.([wl])\)', s)
    if m: return ('x', int(m[3][1]), int(m[2] or '0', 16) * (-1 if m[1] else 1), REG[m[4]], m[5])
    m = re.fullmatch(r'\$([0-9a-f]+)\.([wl])', s)
    if m:
        v = int(m[1], 16); return ('abs', (v | 0xFFFF0000) if m[2] == 'w' and v & 0x8000 and v < 0x10000 else v)
    m = re.fullmatch(r'\$([0-9a-f]+)\(pc\)', s)
    if m: return ('abs', int(m[1], 16))
    m = re.fullmatch(r'\$([0-9a-f]+)\(pc, ([ad]\d)\.([wl])\)', s)
    if m: return ('px', int(m[1], 16), REG[m[2]], m[3])
    m = re.fullmatch(r'\$([0-9a-f]+)', s)
    if m: return ('abs', int(m[1], 16))
    if '/' in s or '-' in s:
        r = []
        for p in s.split('/'):
            if '-' in p:
                x, y = p.split('-'); r += [(x[0], k) for k in range(int(x[1]), int(y[1]) + 1)]
            else: r.append(REG[p])
        return ('lista', tuple(r))
    raise ValueError(s)


OPS = {}; RUINS = {}
for a in sorted(T.code):
    i = T.ins(a); mn, _, sz = i.mnemonic.partition('.')
    if mn in ('moveq',): sz = 'l'
    if mn == 'lea': sz = 'l'
    parts = re.split(r',\s*(?![^()]*\))', i.op_str) if i.op_str else []
    try:
        o = tuple(opnd(p, mn) for p in parts)
        if mn == 'movem' and len(o) == 2: o = tuple(('lista', (x,)) if x[0] in 'da' and len(x) == 2 and x[0] in ('d', 'a') else x for x in o)
        if mn in ('addq', 'subq') and o[1][0] == 'a': sz = 'l'
        OPS[a] = Op(a, mn, sz or 'w', o, i.size)
    except Exception as e: RUINS[a] = f'{i.mnemonic} {i.op_str} {e}'
COND = {'beq', 'bne', 'bcs', 'bcc', 'bhi', 'bls', 'bge', 'blt', 'bgt', 'ble', 'bmi', 'bpl'}
IND = -1                                                                 # no ficticio: alvo de qualquer salto indireto


def alvo(op):
    o = op.ops[-1]
    return o[1] if o[0] == 'abs' else IND


# pea X / move.w #sr,-(a7) / rte = goto X
GOTO = {}
for a, o in OPS.items():
    if o.mn == 'pea' and o.ops[0][0] == 'abs':
        b = a + o.n; p = OPS.get(b); q = OPS.get(b + p.n) if p else None
        if p and q and p.mn == 'move' and p.ops[1] == ('-', 7) and q.mn == 'rte': GOTO[a] = o.ops[0][1]

ENTIND = set(T.handlers) | set(T.inits) | {v for t in T.tabs.values() for v in t if v in OPS}
for a, o in OPS.items():                                                 # lea de codigo tambem pode virar salto indireto
    if o.mn in ('lea', 'movea', 'move') and o.ops[0][0] in ('abs', '#') and o.ops[0][1] in T.code and (o.mn == 'lea' or o.sz == 'l') and o.ops[0][1] >= 0x400: ENTIND.add(o.ops[0][1])
_cod = set()
for a, o in OPS.items(): _cod |= set(range(a, a + o.n))
for p in range(0, len(ROM) - 3, 2):                                      # ponteiros para codigo em tabelas da ROM
    if p not in _cod:
        v = int.from_bytes(ROM[p:p + 4], 'big')
        if 0x400 <= v < 0x40000 and v in OPS: ENTIND.add(v)
for a, o in OPS.items():                                                 # jmp tabela(pc,dn) com desvios em sequencia
    if o.mn == 'jmp' and o.ops[0][0] == 'px':
        p = o.ops[0][1]
        while p in OPS and OPS[p].mn == 'bra': ENTIND.add(p); p += OPS[p].n


def sucs(a):
    """(sucessores normais, chamada ou None, retorna?)"""
    o = OPS[a]; nx = a + o.n
    if a in GOTO: return [GOTO[a]], None, False
    if o.mn in COND or o.mn in ('dbra', 'dbeq'): return [alvo(o), nx], None, False
    if o.mn == 'bra' or o.mn == 'jmp': return [alvo(o)], None, False
    if o.mn in ('bsr', 'jsr'): return [nx], alvo(o), False
    if o.mn in ('rts', 'rte'): return [], None, True
    return [nx], None, False


# ---------------------------------------------------------------- funcoes: que instrucoes cada entrada alcanca sem retornar
CHAMADAS = collections.defaultdict(set)                                  # alvo -> enderecos de retorno
for a in OPS:
    s, c, r = sucs(a)
    if c is not None: CHAMADAS[c].add(s[0])
FUNC = set(CHAMADAS) - {IND} | ENTIND
corpo = {}


def corpo_de(f):
    if f in corpo: return corpo[f]
    v = set(); p = [f] if f != IND else sorted(ENTIND)
    while p:
        a = p.pop()
        if a == IND: v.add(IND); continue
        if a in v or a not in OPS: continue
        v.add(a); p += sucs(a)[0]
    corpo[f] = v; return v


RETS = {}                                                                # rts -> funcoes a que pertence
for f in list(FUNC) + [IND]:
    if f == IND: continue
    c = corpo_de(f)
    for a in c:
        if a != IND and OPS[a].mn in ('rts', 'rte'): RETS.setdefault(a, set()).add(f)
    # salto indireto no fim da funcao: os retornos dos alvos tambem voltam para quem chamou f
SALTA_IND = {f for f in FUNC if IND in corpo_de(f)}
RETORNOS = {}                                                            # rts -> enderecos onde a execucao continua
volta_ind = set(CHAMADAS[IND]) | {r for f in SALTA_IND for r in CHAMADAS[f]}
for a, fs in RETS.items():
    s = set()
    for f in fs:
        s |= CHAMADAS[f]
        if f in ENTIND: s |= volta_ind
    RETORNOS[a] = s

# ---------------------------------------------------------------- vida: flags N1 Z2 V4 C8 X16, metades altas D 32<<n, A 8192<<n
N, Z, V, C, X = 1, 2, 4, 8, 16
def DH(n): return 32 << n
def AH(n): return 8192 << n


LOGICA = {'move', 'moveq', 'tst', 'clr', 'and', 'andi', 'or', 'ori', 'eor', 'eori', 'not', 'ext', 'swap', 'muls', 'mulu', 'divu', 'divs', 'tas'}
ARIT = {'add', 'addi', 'addq', 'sub', 'subi', 'subq', 'neg', 'asl', 'asr', 'lsl', 'lsr'}
USA = {'beq': Z, 'bne': Z, 'bcs': C, 'bcc': C, 'bhi': C | Z, 'bls': C | Z, 'bge': N | V, 'blt': N | V, 'bgt': N | V | Z, 'ble': N | V | Z, 'bmi': N, 'bpl': N,
       'dbeq': Z, 'addx': X, 'subx': X, 'abcd': X, 'sbcd': X}


def flags_def(o):
    if o.mn == 'move' and o.ops[1][0] in ('ccr',): return 31
    if o.mn == 'move' and o.ops[1][0] == 'sr': return 0
    if o.ops and o.ops[-1][0] == 'a' and o.mn not in ('cmpa', 'cmp'): return 0
    if o.mn in LOGICA: return N | Z | V | C
    if o.mn in ('cmp', 'cmpi', 'cmpa', 'cmpm', 'rol', 'ror'): return N | Z | V | C
    if o.mn in ARIT or o.mn in ('addx', 'subx', 'abcd', 'sbcd'): return 31
    if o.mn in ('btst', 'bset', 'bclr', 'bchg'): return Z
    return 0


def regs(a, ent=None):
    """(lidas, escritas): metades altas"""
    o = OPS[a]; u = d = 0
    for k, x in enumerate(o.ops):
        if x[0] in ('m', '+', '-', 'x') and x[1] != 7:
            hi = ent[x[1]][0] if ent else None
            if hi is None: u |= AH(x[1])
        if x[0] == 'x' and x[4] == 'l': u |= DH(x[3][1]) if x[3][0] == 'd' else AH(x[3][1])
        if x[0] == 'px' and x[3] == 'l': u |= DH(x[2][1])
        if x[0] == 'lista':
            for t, n in x[1]:
                b = DH(n) if t == 'd' else AH(n) if n != 7 else 0
                if k == 0: u |= b if o.sz == 'l' else 0
                else: d |= b
    s = o.ops[0] if len(o.ops) > 1 else None; t = o.ops[-1] if o.ops else None
    L = o.sz == 'l'
    if s and s[0] == 'd' and L and o.mn not in ('btst', 'bset', 'bclr', 'bchg', 'lsl', 'lsr', 'asl', 'asr', 'rol', 'ror'): u |= DH(s[1])
    if s and s[0] == 'a' and s[1] != 7 and L and o.mn not in ('lea',): u |= AH(s[1])
    if t and t[0] == 'd':
        n = t[1]
        if o.mn in ('move', 'moveq', 'clr'): d |= DH(n) if L else 0
        elif o.mn in ('ext',): d |= DH(n) if L else 0
        elif o.mn in ('mulu', 'muls'): d |= DH(n)
        elif o.mn in ('divu', 'divs', 'swap'): u |= DH(n); d |= DH(n)
        elif o.mn in ('btst', 'bset', 'bclr', 'bchg'): u |= DH(n)
        elif L: u |= DH(n)
        if o.mn == 'exg': u |= DH(n); 
    if t and t[0] == 'a' and t[1] != 7:
        n = t[1]
        if o.mn == 'lea' and o.ops[0][0] == 'm' and o.ops[0][1] == n: u |= AH(n) if ent is None or ent[n][0] is None else 0
        elif o.mn in ('lea', 'movea'): d |= AH(n)
        elif o.mn == 'exg': u |= AH(n)
        elif o.mn in ('cmpa', 'cmp'): u |= AH(n)
        elif ent is None or ent[n][0] is None: u |= AH(n)                # adda/suba/addq: so se a parte alta importar
    if o.mn == 'exg':
        for r in o.ops: u |= DH(r[1]) if r[0] == 'd' else AH(r[1])
    if o.mn in ('jmp', 'jsr') and o.ops[0][0] == 'm': u |= AH(o.ops[0][1])
    return u, d


def vida(ent):
    pred = collections.defaultdict(set); vi = collections.defaultdict(int); vo = collections.defaultdict(int)
    for a in OPS:
        s, c, r = sucs(a)
        for x in s: pred[x].add(a)
        if c is not None: pred[c].add(a)
        if r:
            for x in RETORNOS.get(a, ()): pred[x].add(a)
    for x in ENTIND: pred[x].add(IND)
    def uso(a):
        o = OPS[a]; u, d = regs(a, ent.get(a) if ent else None)
        return u | USA.get(o.mn, 0), d | flags_def(o)
    UD = {a: uso(a) for a in OPS}
    p = collections.deque(sorted(OPS, reverse=True)); em = set(p)
    TUDO = (1 << 21) - 1
    while p:
        a = p.popleft(); em.discard(a)
        if a == IND:
            n = 0
            for x in ENTIND: n |= vi[x] & ~31                            # nenhum flag passa por salto indireto
        else:
            s, c, r = sucs(a); n = 0
            if c is not None: n = vi[c] | (vi[s[0]] & ~31)
            elif r: 
                for x in RETORNOS.get(a, ()): n |= vi[x]
            else:
                for x in s: n |= vi[x]
            vo[a] = n; u, d = UD[a]; n = (n & ~d) | u
        if n != vi[a]:
            vi[a] = n
            for x in pred[a]:
                if x not in em: em.add(x); p.append(x)
    global VENT; VENT = vi
    return vo


# ---------------------------------------------------------------- ponteiros: (palavra alta, paridade, valor) ou None
TOPO = (None, None, None)


def junta(p, q):
    if p is None: return q
    if q is None: return p
    return tuple(junta1(a, b) for a, b in zip(p, q))


def junta1(a, b):
    hi, par, v = (x if x == y else None for x, y in zip(a, b))
    if hi is not None and hi < 0x10 and v is None and any(x[2] is not None and (x[2] & 0xFFFF) >= 0xA000 for x in (a, b)): hi = None      # pode atravessar o banco dentro do laco
    return (hi, par, v)


def constante(v):
    v &= 0xFFFFFFFF; return (v >> 16, v & 1, v)


def desloca(r, k, par=True):
    """r + deslocamento desconhecido (k=None) ou conhecido"""
    hi, p, v = r
    if k is not None:
        if v is not None: return constante(v + k)
        return (hi, None if p is None else (p + k) & 1, None)
    if hi is not None and hi < 0x10 and not (v is not None and (v & 0xFFFF) < 0xA000 and (v & 0xFFFF) >= 0x2000): hi = None      # tabela na ROM perto do fim do banco
    return (hi, None, None)


OBJ = (0xFFFF, 0, None)                                                  # A5 e A6 de origem desconhecida: objeto na RAM, endereco par


def transf(a, e):
    e = transf_(a, e)
    if a == 0xC274: e = e[:5] + ((None, 0, None),) + e[6:]                 # unica vez em que A5 aponta para a ROM: lista de aparicoes
    return e[:5] + tuple(OBJ if x == TOPO else x for x in e[5:])


def transf_(a, e):
    o = OPS[a]; e = list(e)
    def ld(x):
        if x[0] == 'a': return e[x[1]] if x[1] != 7 else TOPO
        if x[0] == '#': return constante(x[1])
        return TOPO
    inc = {'b': 1, 'w': 2, 'l': 4}.get(o.sz, 2)
    for x in o.ops:                                                      # acesso de palavra prova que o ponteiro e par
        if x[0] in ('m', '+', '-') and o.sz in 'wl' and x[1] != 7 and o.mn not in ('lea', 'pea', 'btst', 'bset', 'bclr', 'bchg', 'jmp', 'jsr') and (x[0] != 'm' or not x[2] & 1):
            r = e[x[1]]; e[x[1]] = (r[0], 0, r[2])
    if o.mn == 'movem':
        for x in o.ops:
            if x[0] == 'lista' and x is o.ops[1]:
                for t, n in x[1]:
                    if t == 'a' and n != 7: e[n] = TOPO
        for x in o.ops:
            if x[0] == '+' and x[1] != 7: e[x[1]] = desloca(e[x[1]], inc * len(o.ops[1][1]))
            if x[0] == '-' and x[1] != 7: e[x[1]] = desloca(e[x[1]], -inc * len(o.ops[0][1]))
        return tuple(e)
    for x in o.ops:
        if x[0] == '+' and x[1] != 7: e[x[1]] = desloca(e[x[1]], inc)
        if x[0] == '-' and x[1] != 7: e[x[1]] = desloca(e[x[1]], -inc)
    t = o.ops[-1] if o.ops else None
    if o.mn == 'exg':
        x, y = o.ops
        if x[0] == 'a' and y[0] == 'a': e[x[1]], e[y[1]] = e[y[1]], e[x[1]]
        else:
            for r in o.ops:
                if r[0] == 'a': e[r[1]] = TOPO
        return tuple(e)
    if t and t[0] == 'a' and t[1] != 7:
        n = t[1]; s = o.ops[0]
        if o.mn == 'lea':
            if s[0] == 'abs': e[n] = constante(s[1])
            elif s[0] == 'm': e[n] = desloca(e[s[1]], s[2]) if s[1] != 7 else TOPO
            elif s[0] == 'x': e[n] = desloca(e[s[1]], None)
            elif s[0] == 'px': e[n] = desloca(constante(s[1]), None)
        elif o.mn == 'movea':
            if o.sz == 'w':
                if s[0] == '#': v = s[1] & 0xFFFF; e[n] = constante(v | 0xFFFF0000 if v & 0x8000 else v)
                else: e[n] = (0xFFFF, None, None)                        # ponteiro curto em memoria ou registrador: sempre RAM de trabalho
            else:
                e[n] = ld(s)
                if s == ('+', 7): e[n] = TOPO
        elif o.mn in ('adda', 'addq', 'suba', 'subq', 'add', 'sub'):
            k = s[1] if s[0] == '#' else None
            if k is not None and o.mn[0] == 's': k = -k
            e[n] = desloca(e[n], k)
    return tuple(e)


MODIFICA = {}


def modificados():
    """registradores A que cada funcao pode mudar (incluindo o que ela chama)"""
    prop = {}
    for f in list(FUNC) + [IND]:
        m = 0
        for a in corpo_de(f) - {IND}:
            o = OPS[a]
            for x in o.ops:
                if x[0] in '+-' and x[1] != 7: m |= 1 << x[1]
            t = o.ops[-1] if o.ops else None
            if t and t[0] == 'a' and o.mn not in ('cmpa', 'cmp') and t[1] != 7: m |= 1 << t[1]
            if o.mn == 'exg':
                for x in o.ops:
                    if x[0] == 'a': m |= 1 << x[1]
            if o.mn == 'movem' and o.ops[1][0] == 'lista':
                for x in o.ops[1][1]:
                    if x[0] == 'a' and x[1] != 7: m |= 1 << x[1]
        prop[f] = m
    muda = True
    chama = {f: {sucs(a)[1] for a in corpo_de(f) - {IND} if sucs(a)[1] is not None} | ({IND} if IND in corpo_de(f) and f != IND else set()) for f in prop}
    while muda:
        muda = False
        for f in prop:
            m = prop[f]
            for c in chama[f]: m |= prop.get(c, 127)
            if m != prop[f]: prop[f] = m; muda = True
    return prop


def ponteiros():
    MODIFICA.update(modificados())
    ent = {}; T0 = (TOPO,) * 5 + (OBJ,) * 2
    fila = collections.deque()

    def poe(a, e):
        if a not in OPS and a != IND: return
        n = junta(ent.get(a), e)
        if n != ent.get(a): ent[a] = n; fila.append(a)
    chamou = collections.defaultdict(dict)                                # retorno -> estado antes da chamada
    saida = {}                                                           # funcao -> estado conjunto nos rts
    for a in (0x40E, 0x2F60): poe(a, T0)
    vistos = 0
    def volta(ret, f, e):
        m = MODIFICA.get(f, 127); s = saida.get(f)
        if s is None and m: return
        poe(ret, tuple(e[k] if not m >> k & 1 else s[k] for k in range(7)))
    deps = collections.defaultdict(set)
    def solta(f):
        for ret, e in list(chamou[f].items()): volta(ret, f, e)
    def roda():
        while fila:
            a = fila.popleft(); e = ent[a]
            if a == IND:
                for x in ENTIND: poe(x, e)
                continue
            s, c, r = sucs(a); f = transf(a, e)
            if c is not None:
                poe(c, f); chamou[c][s[0]] = junta(chamou[c].get(s[0]), f); volta(s[0], c, chamou[c][s[0]])
            elif r:
                fs = set(RETS.get(a, ()))
                if fs & ENTIND: fs |= {IND} | SALTA_IND
                for g in fs:
                    n = junta(saida.get(g), f)
                    if n != saida.get(g): saida[g] = n; solta(g)
            else:
                for x in s: poe(x, f)
    roda()
    # codigo a que nenhum caminho chegou (rotinas sem referencia): entra com estado desconhecido
    for a in sorted(FUNC | set(OPS)):
        if a not in ent: poe(a, T0); roda()
    return ent


ENT = ponteiros()
VIVA = vida(ENT)
if __name__ == '__main__':
    print(len(OPS), 'instrucoes; nao decodificadas', len(RUINS), list(RUINS.items())[:5]); print('goto', {hex(a): hex(b) for a, b in GOTO.items()}, 'indiretos', len(ENTIND))
    c = collections.Counter(); par = collections.Counter(); ex = collections.defaultdict(list)
    for a, o in OPS.items():
        if o.mn in ('lea', 'pea'): continue
        for x in o.ops:
            if x[0] in ('m', '+', '-', 'x') and x[1] != 7:
                h = ENT[a][x[1]][0]; k = 'ram' if h in (0xFFFF, 0xFF) else 'rom' if h is not None and h < 8 else 'video' if h is not None else '?'
                c[k, x[1]] += 1
                if k == '?': ex[x[1]].append(hex(a))
                if o.sz == 'b' and x[0] != 'x': par[ENT[a][x[1]][1], x[1]] += 1
    print(sorted(c.items(), key=lambda x: -x[1])); print('paridade', sorted(par.items(), key=lambda x: -x[1])); print({k: v[:12] for k, v in ex.items()})
    fl = collections.Counter()
    for a, o in OPS.items():
        d = flags_def(o); fl[VIVA[a] & 31 & d] += 1
        if not d and VIVA[a] & 31: fl['atravessa', o.mn] += 1
    print(fl)
