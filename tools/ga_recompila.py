#!/usr/bin/env python3
"""Gera em SAIDA um fonte de Golden Axe que pode ser montado de novo (68000 e Z80).

Uso: ga_recompila.py TRABALHO CAPTURAS SAIDA
  TRABALHO  contem decomp.c e driver_de_som.asm (Ghidra)
  CAPTURAS  as mesmas de ga_tudo.sh
Cada instrucao e montada pelo GNU as (68000) ou z80asm e comparada com a ROM. Quando o montador escolhe outra
codificacao para a mesma instrucao, ela vira dc.w/defb com a instrucao no comentario, e a contagem e informada.
"""
import bisect, collections, os, re, subprocess, sys
AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
TRAB, CAP, OUT = (os.path.abspath(x) for x in sys.argv[1:4])
SAIDA = OUT; sys.argv = ['ga_codigo.py', TRAB, CAP, '/nao_usado']
# reaproveita nomes, comentarios e rastreio de ga_codigo.py, sem a parte que grava arquivos
exec(compile(open(f'{AQUI}/ga_codigo.py').read().split('# ---------------------------------------------------------------- gravacao')[0], 'ga_codigo.py', 'exec'))
OUT = SAIDA; P = R.p; Z = bytes(R.z[:0x8000])
F68, FZ = f'{OUT}/fonte/68000', f'{OUT}/fonte/z80'
FIM_COD = max(m[1] for m in M.MODULOS)
CODIGO = sorted(T.code)
DENTRO = {a + k for a in CODIGO for k in range(1, T.code[a])}          # enderecos no meio de uma instrucao


def ascii_(s): return s.encode('ascii', 'replace').decode()


# ---------------------------------------------------------------- 68000: rotulos usados
usa = set()


def simboliza(a):
    """texto da instrucao com enderecos trocados por rotulos"""
    i = INS[a]; op = i.op_str; mn = i.mnemonic

    def troca(x, t, suf):
        usa.add(t); return op[:x.start()] + rot(t) + suf + op[x.end():]
    if re.match(r'^(b\w+|db\w+|jmp|jsr)', mn) and not mn.startswith(('btst', 'bset', 'bclr', 'bchg')):
        x = re.search(r'\$([0-9a-f]+)(\.l)?$', op)
        if x and int(x.group(1), 16) < 0x80000: return mn, troca(x, int(x.group(1), 16), x.group(2) or '')
    x = re.search(r'\$([0-9a-f]+)(?=\(pc)', op, re.I)
    if x: return mn, troca(x, int(x.group(1), 16), '')
    x = re.search(r'(?<!#)\$([0-9a-f]+)\.l\b', op)
    if x and 0x400 <= int(x.group(1), 16) < 0x80000: return mn, troca(x, int(x.group(1), 16), '.l')
    x = re.search(r'#\$([0-9a-f]+)', op)                                 # ponteiro imediato: so se for algo conhecido
    if x and mn in ('move.l', 'movea.l'):
        t = int(x.group(1), 16)
        if t in SCR or t in T.funcs or t in TABNOME: usa.add(t); return mn, op[:x.start()] + '#' + rot(t) + op[x.end():]
    return mn, op


def escreve(a):
    """acerta a notacao do capstone para a do GNU as"""
    mn, op = simboliza(a)
    if mn == 'moveq': op = re.sub(r'#\$([89a-f][0-9a-f])\b', lambda x: f'#-${256 - int(x.group(1), 16):x}', op)
    if mn in ('exg.l', 'abcd.b', 'sbcd.b'): mn = mn[:-2]
    return mn, re.sub(r'(?<![\w$])\$0\((a\d)\)', r'$0.w(\1)', op)      # deslocamento zero escrito na ROM: ".w" impede o as de elimina-lo


TXT = {a: escreve(a) for a in CODIGO}
for t, v in T.tabs.items(): usa.add(t); usa.update(v)
usa |= set(SCR) | set(TABNOME) | {l for l in nome}
VETORES = [R.l(4 * k) for k in range(64)]
usa.update(v for v in VETORES[1:] if v in T.code)
CORTES = sorted({a for a in usa if a < 0x80000 and a not in DENTRO})
CORTE_SET = set(CORTES)
# textos do jogo (ASCII): saem como dc.b 'TEXTO' para poderem ser lidos e editados
TEXTOS = {m.start(): m.group() for m in re.finditer(rb'[A-Z0-9 .,!?:/-]{6,}', bytes(P[:FIM_COD])) if len(re.findall(rb'[A-Z]', m.group())) >= 4 and not any(m.start() + k in T.code for k in range(len(m.group())))}
for a0, t0 in list(TEXTOS.items()):                                      # um rotulo no meio divide o texto
    c = [a0] + [x for x in CORTES if a0 < x < a0 + len(t0)] + [a0 + len(t0)]
    if len(c) > 2: del TEXTOS[a0]; TEXTOS.update({x: t0[x - a0:y - a0] for x, y in zip(c, c[1:])})
INI_TXT = sorted(TEXTOS)


def prox_corte(a, fim):
    k = bisect.bisect_right(CORTES, a); c = CORTES[k] if k < len(CORTES) else fim
    k = bisect.bisect_left(CODIGO, a + 1); d = CODIGO[k] if k < len(CODIGO) else fim
    return min(c, d, fim)


def bloco(ini, fim, bruto, definidos, marcas):
    """linhas de fonte para ini..fim; bruto = conjunto de instrucoes gravadas como dc.w"""
    out = []; a = ini
    while a < fim:
        if a in CORTE_SET:
            if a in T.funcs or a in nome:
                out.append('')
                if a in M.ROTINAS and M.ROTINAS[a][1]: out.append('* ' + ascii_(M.ROTINAS[a][1]))
            out.append(rot(a) + ':'); definidos.add(a)
        if a in T.code:
            n = T.code[a]; com = linha(a).split(';', 1)[1].split('  ', 2); com = com[2] if len(com) > 2 else ''
            if marcas: out.append(f'i_{a:05X}:')
            mn, op = TXT[a]
            if a in bruto:
                s = '    dc.w    ' + ','.join(f'${R.w(a + k):04X}' for k in range(0, n, 2)); com = f'{mn} {op}  {com}'
            else: s = f'    {mn:<8}{op.replace(", ", ",")}'
            out.append(f'{s:<56}; {a:05X} {ascii_(com)}'.rstrip()); a += n; continue
        b = prox_corte(a, fim)
        if a in SCR and a + 2 * (SCR[a] > 4) + SCR[a] * len(R.script(a, SCR[a])) <= b:
            t = SCR[a]; p = R.script(a, t)
            out.append(f'* script de {t} bytes por passo, {len(p)} passos')
            if t > 4: out.append(f'    dc.w    {len(p)}'); a += 2
            for x in p:
                s = '    dc.b    ' + ','.join(f'${v:02X}' for v in P[a:a + t])
                out.append(f'{s:<64}; dur {x["dur"]} dx {x["dx"]} dy {x["dy"]} quadro {x["quadro"]}'); a += t
            continue
        if a in T.tabs:
            for v in T.tabs[a]:
                if a + 4 > b: break
                out.append(f'    dc.l    {rot(v)}'); a += 4
            if a == b: continue
        if b - a >= 0x400:                                               # dados grandes: arquivo binario
            arq = f'dados/{a:05X}.bin'; open(f'{F68}/{arq}', 'wb').write(P[a:b]); out.append(f'    incbin  "{arq}"'); a = b; continue
        while a < b:
            if a in TEXTOS and a + len(TEXTOS[a]) <= b:
                t = TEXTOS[a].decode(); s = f"    dc.b    '{t}'"; out.append(f'{s:<56}; {a:05X}'); a += len(t); continue
            k = bisect.bisect_right(INI_TXT, a); n = min(16, b - a, (INI_TXT[k] if k < len(INI_TXT) else b) - a)
            if a & 1 or n == 1: n = 1; s = f'    dc.b    ${P[a]:02X}'
            else: n &= ~1; s = '    dc.w    ' + ','.join(f'${R.w(a + k):04X}' for k in range(0, n, 2))
            out.append(f'{s:<56}; {a:05X}'); a += n
    return out


def grava_68000(bruto, marcas):
    subprocess.run(['rm', '-rf', F68]); os.makedirs(F68 + '/dados')
    definidos = set(); inc = []

    def arq(nome_, titulo, linhas, a, b):
        os.makedirs(os.path.dirname(f'{F68}/{nome_}'), exist_ok=True)
        open(f'{F68}/{nome_}', 'w').write('\n'.join([f'* Golden Axe (Sega System 16B): {ascii_(titulo)}', f'* ${a:05X} a ${b - 1:05X}'] + linhas) + '\n'); inc.append(nome_)
    v = [f'    dc.l    ${VETORES[0]:08X}'.ljust(56) + '; pilha inicial']
    v += [f'    dc.l    {rot(x) if x in CORTE_SET and x in T.code else f"${x:08X}"}'.ljust(56) + f'; vetor {k}' for k, x in enumerate(VETORES) if k]
    arq('vetores.s', 'vetores de excecao do 68000', v + bloco(0x100, 0x400, bruto, definidos, marcas), 0, 0x400)
    a = 0x400
    for ini, fim, d, n, titulo in sorted(M.MODULOS):
        if ini > a: arq(f'dados_{a:05X}.s', 'trecho entre modulos', bloco(a, ini, bruto, definidos, marcas), a, ini)
        arq(f'{d}/{n}.s', titulo, bloco(max(a, ini), fim, bruto, definidos, marcas), ini, fim); a = max(a, fim)
    arq('dados_graficos_e_mapas.s', 'paletas, mapas de cenario, tabela de quadros e demais dados', bloco(a, 0x80000, bruto, definidos, marcas), a, 0x80000)
    eq = [f'{rot(t)} equ ${t:X}' for t in sorted(usa - definidos)]        # referencias ao meio de uma instrucao ou fora da ROM
    open(f'{F68}/equivalencias.s', 'w').write('* Enderecos citados que nao iniciam nenhum trecho do fonte\n' + '\n'.join(eq) + '\n')
    open(f'{F68}/principal.s', 'w').write('* Golden Axe: programa do 68000. Monte com compila.sh.\n    include equivalencias.s\n' + ''.join(f'    include {x}\n' for x in inc))
    return len(eq)


FERR = os.environ.get('FERRAMENTAS', f'{OUT}/ferramentas')
AMB = dict(os.environ, PATH=f'{FERR}/usr/bin:' + os.environ['PATH'], LD_LIBRARY_PATH=f'{FERR}/usr/lib/x86_64-linux-gnu', LC_ALL='C')


def cmd(*a, cwd=None): return subprocess.run(a, cwd=cwd, env=AMB, capture_output=True, text=True)


def monta(ident):
    """monta com marcas; devolve (binario, {endereco: posicao}) ou o conjunto de linhas com erro"""
    r = cmd('m68k-linux-gnu-as', '--mri', '-m68000', '--register-prefix-optional', '-o', '/tmp/opencode/ga/w/rc.o', 'principal.s', cwd=F68)
    ruins = set(); outros = []
    for L in r.stderr.splitlines():
        x = re.match(r'(.+?):(\d+): Error', L)
        if not x: continue
        try: y = re.search(r'; ([0-9A-F]{5})', open(f'{F68}/{x.group(1)}').read().split('\n')[int(x.group(2)) - 1])
        except OSError: y = None
        if y: ruins.add(int(y.group(1), 16))
        else: outros.append(L)
    if outros and not ruins: sys.exit('erros sem instrucao: ' + '\n'.join(outros[:10]))
    if ruins: return None, ruins
    r = cmd('m68k-linux-gnu-ld', '-Ttext=0', '-e', '0', '--oformat', 'elf32-m68k', '-o', '/tmp/opencode/ga/w/rc.elf', '/tmp/opencode/ga/w/rc.o')
    if r.returncode: sys.exit(r.stderr[:2000])
    cmd('m68k-linux-gnu-objcopy', '-O', 'binary', '-j', '.text', '/tmp/opencode/ga/w/rc.elf', '/tmp/opencode/ga/w/rc.bin')
    pos = {int(x[2][2:], 16): int(x[0], 16) for x in (L.split() for L in cmd('m68k-linux-gnu-nm', '/tmp/opencode/ga/w/rc.elf').stdout.splitlines()) if x[-1].startswith('i_')}
    return open('/tmp/opencode/ga/w/rc.bin', 'rb').read(), pos


# ---------------------------------------------------------------- 68000: ajusta ate bater com a ROM
bruto = set()
for volta in range(12):
    grava_68000(bruto, True)
    b, pos = monta(volta)
    if b is None: bruto |= pos; print('volta', volta, 'recusadas pelo montador', len(pos)); continue
    # primeiro as de tamanho diferente (deslocam tudo); so depois as de bytes diferentes
    novos = {a for a in pos if a + T.code[a] in pos and pos[a + T.code[a]] - pos[a] != T.code[a]}
    if not novos: novos = {a for a in pos if b[pos[a]:pos[a] + T.code[a]] != P[a:a + T.code[a]]}
    print('volta', volta, 'tamanho', hex(len(b)), 'diferentes', len(novos))
    if not novos: break
    bruto |= novos
n_eq = grava_68000(bruto, False)
b, _ = monta(None)
if b != bytes(P): sys.exit('68000: o fonte final nao reproduz a ROM')
print(f'68000: {len(CODIGO)} instrucoes, {len(CODIGO) - len(bruto)} como mnemonico, {len(bruto)} como dc.w; {n_eq} equivalencias')
print('  dc.w por instrucao:', collections.Counter(TXT[a][0] for a in bruto).most_common(8))

# ---------------------------------------------------------------- Z80
os.makedirs(FZ, exist_ok=True)
it = []; rotz = collections.OrderedDict(); espera = []
fim_lista = 0
for L in open(f'{TRAB}/driver_de_som.asm'):
    x = re.match(r'^(\w+):\s*$', L)
    if x: espera.append(x.group(1)); continue
    x = re.match(r'^  ([0-9A-F]{4}): (.{13}) ?(.*)$', L.rstrip('\n'))
    if not x: continue
    a = int(x.group(1), 16)
    for e in espera: rotz.setdefault(a, e.lower())
    espera = []
    if x.group(2).startswith('db '): fim_lista = a; continue             # dados sao relidos da ROM
    it.append((a, len(x.group(2).split()), x.group(3).strip()))
INZ = {a: (n, s) for a, n, s in it}
miolo = {a + k for a, n, _ in it for k in range(1, n)}
rotz = {a: r for a, r in rotz.items() if a not in miolo}
SALTO = re.compile(r'^(JP|JR|CALL|DJNZ)\b')


def zins(a):
    s = INZ[a][1]
    if SALTO.match(s):
        x = re.search(r'0x([0-9a-f]+)$', s)
        if x and int(x.group(1), 16) in rotz: return s[:x.start()].lower() + rotz[int(x.group(1), 16)]
    return s.lower().replace("af,af_", "af,af'")


def grava_z80(bz, dest):
    out = ['; Golden Axe (Sega System 16B): driver de som do Z80 (epr-12390.ic8)', '\torg 0']; a = 0; mapa = {}
    L = sorted(set(INZ) | set(rotz))
    while a < 0x8000:
        if a in rotz: out.append(rotz[a] + ':')
        if a in INZ:
            n = INZ[a][0]
            out.append(f'\tdefb {",".join(f"0x{v:02x}" for v in Z[a:a + n])}\t; {a:04X} {zins(a)}' if a in bz else f'\t{zins(a)}\t; {a:04X}')
            mapa[len(out)] = a; a += n; continue
        k = bisect.bisect_right(L, a); b = min(L[k] if k < len(L) else 0x8000, a + 16)
        if b - a == 16 and k >= len(L) and set(Z[a:]) == {Z[a]}:
            out.append(f'\tdefs {0x8000 - a},0x{Z[a]:02x}'); break
        out.append(f'\tdefb {",".join(f"0x{v:02x}" for v in Z[a:b])}\t; {a:04X}'); a = b
    open(dest, 'w').write('\n'.join(out) + '\n'); return mapa


bz = set()
for volta in range(12):
    mapa = grava_z80(bz, f'{FZ}/driver_de_som.s')
    r = cmd('z80asm', '-o', '/tmp/opencode/ga/w/rz.bin', '-l', 'driver_de_som.s', cwd=FZ)
    ruins = {mapa[int(x)] for x in re.findall(r':(\d+): error', r.stderr) if int(x) in mapa}
    if ruins: bz |= ruins; continue
    if r.returncode: sys.exit(r.stderr[:1500])
    b = open('/tmp/opencode/ga/w/rz.bin', 'rb').read()
    if b == Z: break
    k = next((i for i in range(min(len(b), len(Z))) if b[i] != Z[i]), None)
    if k is None: sys.exit(f'z80: tamanho {len(b)}')
    c = max(a for a in INZ if a <= k); bz.add(c)
else: sys.exit('z80 nao convergiu')
print(f'z80: {len(INZ)} instrucoes, {len(bz)} como defb; identico a ROM: {b == Z}; listagem do Ghidra ia ate {fim_lista:04X}')
