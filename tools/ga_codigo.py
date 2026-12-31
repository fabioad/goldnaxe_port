#!/usr/bin/env python3
"""Separa o codigo 68000 de Golden Axe por tela, personagem, inimigo e parte do motor.

Uso: ga_codigo.py TRABALHO CAPTURAS SAIDA
TRABALHO contem decomp.c (pseudo-C exportado por GoldenAxeDecomp.java no Ghidra).
Para cada modulo grava NOME.asm (desmontagem comentada, com dados separados do codigo) e NOME.c (pseudo-C).
"""
import collections, csv, glob, os, re, sys
TRAB, CAP, OUT = sys.argv[1:4]
from ga_dados import Rom
import ga_modulos as M
os.environ['GA_CAP'] = CAP
import ga_rastreio as T
for s in T.obs: T.push(s, True)
T.run()
R = Rom()
SCR = {int(l.split()[0], 16): int(l.split()[1]) for l in open(f'{CAP}/scripts.tsv')}

CAMPOS = {0x00: 'flags', 0x02: 'manipulador', 0x06: 'quadro', 0x08: 'numero_do_slot', 0x09: 'ordem_de_desenho', 0x0B: 'paleta', 0x0C: 'direcao(b7)/costas(b4)',
          0x0F: 'fase_de_decisao', 0x10: 'x', 0x14: 'z', 0x18: 'y', 0x22: 'estado', 0x23: 'passo_do_script', 0x24: 'duracao_do_passo', 0x26: 'temporizador',
          0x28: 'script', 0x2C: 'x_base', 0x30: 'z_base', 0x34: 'y_base', 0x38: 'registro_de_ia', 0x3D: 'temperamento', 0x3E: 'som_do_golpe', 0x3F: 'variante',
          0x40: 'vel_x', 0x42: 'acel_x', 0x44: 'alvo_vel_x', 0x46: 'vel_z', 0x48: 'acel_z', 0x4A: 'alvo_vel_z', 0x4C: 'vel_y', 0x54: 'altura_do_chao',
          0x58: 'colisao', 0x64: 'espera', 0x66: 'altura_do_degrau', 0x68: 'caixa', 0x70: 'energia', 0x72: 'golpes_que_recebe', 0x73: 'golpes_que_da',
          0x74: 'parametro_de_aparicao', 0x79: 'golpe_recebido', 0x7B: 'vulnerabilidade', 0x80: 'objeto_acoplado'}
RAM = {0xEC2A: 'contador_de_quadros', 0xEC2B: 'contador_de_quadros_baixo', 0xED4A: 'fase', 0xED32: 'camera_x', 0xED5A: 'inimigos_vivos', 0xED5C: 'vaga_p1_esquerda',
       0xED5D: 'vaga_p1_direita', 0xED5E: 'vaga_p2_esquerda', 0xED5F: 'vaga_p2_direita', 0xED60: 'registros_de_ia', 0xEC9F: 'magia_em_curso', 0xECC9: 'magia_pedida',
       0xECC0: 'bonus_dos_gnomos', 0xECCD: 'numero_da_demo', 0xEC95: 'banco_de_tiles', 0xEC40: 'fila_de_som', 0xE000: 'jogador1', 0xE080: 'jogador2', 0xE030: 'nivel_da_magia',
       0xE018: 'frascos_p1', 0xE098: 'frascos_p2', 0xE022: 'estado_p1', 0xC000: 'objetos', 0xC200: 'objeto_jogador2', 0xE500: 'montarias_livres', 0xE100: 'objetos_pequenos',
       0xEC1C: 'quadro_pronto', 0xEC18: 'controle_de_video'}

# ---------------------------------------------------------------- nomes
nome = {}
usados = set()


def poe(a, n):
    if a in nome: return
    if n in usados: n = f'{n}_{a:05X}'
    nome[a] = n; usados.add(n)


for a, (n, _) in M.ROTINAS.items(): poe(a, n)
for a, n in M.OBJETOS.items(): poe(a, n)
INFANTARIA = {0x198E4: 'elmo_1', 0x1ACAA: 'elmo_2', 0x1C068: 'elmo_3', 0x1D44A: 'maca_1', 0x1E824: 'maca_2', 0x1FC18: 'maca_3', 0x21022: 'maca_4', 0x223E2: 'amazona_1',
              0x23532: 'amazona_2', 0x248FE: 'esqueleto_1', 0x260CA: 'esqueleto_2', 0x277D4: 'esqueleto_3'}
JOGADOR = {0xDEF6: 'ax', 0x117FA: 'tyris', 0x14FB8: 'gilius'}
OUTROS = {0xEFB0: 'ax_na_cauda', 0xFBF6: 'ax_no_azul', 0x107AE: 'ax_no_vermelho', 0x1286E: 'tyris_na_cauda', 0x134B4: 'tyris_no_azul', 0x13FFA: 'tyris_no_vermelho',
          0x1606A: 'gilius_na_cauda', 0x16C50: 'gilius_no_azul', 0x17786: 'gilius_no_vermelho', 0x18696: 'gnomo', 0x28CD2: 'gigante_verde', 0x29CEC: 'gigante_vermelho', 0x2AB9A: 'cavaleiro',
          0x2BCAC: 'cauda_a', 0x2CD52: 'cauda_b', 0x2DE18: 'cauda_c', 0x2F05A: 'azul_a', 0x3010C: 'azul_b', 0x311EA: 'azul_c', 0x325B4: 'vermelho_a', 0x336D4: 'vermelho_b',
          0x34754: 'vermelho_c', 0x35B80: 'death_adder'}
TABNOME = {}
for tab, q in list(INFANTARIA.items()) + list(JOGADOR.items()) + list(OUTROS.items()):
    lista = M.ESTADOS_INIMIGO if tab in INFANTARIA else M.ESTADOS_JOGADOR if tab in JOGADOR else None
    TABNOME[tab] = f'tabela_de_estados_{q}'
    for i, f in enumerate(T.tabs.get(tab, [])):
        poe(f, f'{q}_estado_{i:02d}' + (f'_{lista[i]}' if lista and i < len(lista) else ''))
    # logo depois vem uma tabela unica em tres partes: reacoes a golpes, scripts de alcance e golpes
    prox = min((t for t in T.tabs if t > tab), default=None)
    if prox and prox - tab < 0x100 and prox not in TABNOME:
        L = T.tabs[prox]; ss = [i for i, f in enumerate(L) if f in SCR]
        if len(ss) == 7 and ss[-1] - ss[0] == 6:
            TABNOME[prox] = f'tabela_de_reacoes_{q}'
            TABNOME[prox + 4 * ss[0]] = f'tabela_de_alcance_dos_golpes_{q}'; TABNOME[prox + 4 * ss[0] + 28] = f'tabela_de_golpes_{q}'
            for i, f in enumerate(L):
                if i < ss[0]: poe(f, f'{q}_reacao_{i:02d}')
                elif i > ss[-1]: poe(f, f'{q}_golpe_{i - ss[-1] - 1}')
for i, a in enumerate(sorted(T.inits)): poe(a, f'cria_objeto_{a:05X}')
for t in T.tabs: TABNOME.setdefault(t, f'tabela_{t:05X}')

alvo = set()
INS = {}
for a in sorted(T.code):
    i = T.ins(a); INS[a] = i
    m = re.match(r'^(?:b\w+|db\w+|jmp|jsr)(?:\.\w)?$', i.mnemonic)
    if m:
        x = re.search(r'\$([0-9a-f]+)(?:\.l)?$', i.op_str)
        if x: alvo.add(int(x.group(1), 16))


def rot(a):
    if a in nome: return nome[a]
    if a in T.funcs: return f'sub_{a:05X}'
    if a in SCR: return f'script_{a:05X}'
    if a in TABNOME: return TABNOME[a]
    return f'loc_{a:05X}'


def lea_alvo(a):
    """endereco absoluto de operandos (d16,PC) e .l"""
    i = INS[a]
    x = re.search(r'\(\$([0-9a-f]+),PC\)', i.op_str, re.I)
    if x: return int(x.group(1), 16)
    x = re.search(r'#?\$([0-9a-f]{4,6})(?:\.l)?\b', i.op_str)
    return int(x.group(1), 16) if x else None


def linha(a):
    i = INS[a]; op = i.op_str; c = []
    if re.match(r'^(b\w+|db\w+|jmp|jsr)', i.mnemonic) and not i.mnemonic.startswith(('btst', 'bset', 'bclr', 'bchg')):
        x = re.search(r'\$([0-9a-f]+)(?:\.l)?$', op)
        if x:
            t = int(x.group(1), 16)
            if t in T.code: op = op[:x.start()] + rot(t)
            if t in M.ROTINAS and M.ROTINAS[t][1] and i.mnemonic.startswith(('bsr', 'jsr')): c.append(M.ROTINAS[t][1])
    elif i.mnemonic.startswith('lea') or ', (' in op or i.mnemonic.startswith(('move.l', 'movea')):
        t = lea_alvo(a)
        if t is not None and 0x400 <= t < 0x80000:
            if t in SCR: c.append(f'script_{t:05X}')
            elif t in TABNOME: c.append(TABNOME[t])
            elif t in nome: c.append(nome[t])
    for x in re.finditer(r'(-?)\$([0-9a-f]+)\(a([56])\)', op):
        k = int(x.group(2), 16)
        if x.group(1): continue
        if x.group(3) == '6' and k in CAMPOS and CAMPOS[k] not in c: c.append(CAMPOS[k])
        elif x.group(3) == '6' and k > 0x80 and k - 0x80 in CAMPOS: c.append('acoplado.' + CAMPOS[k - 0x80])
    for x in re.finditer(r'\$(?:ffff)?([ce][0-9a-f]{3})\.w', op):
        k = int(x.group(1), 16)
        if k in RAM: c.append(RAM[k])
    s = f'    {i.mnemonic:<8}{op}'
    s = f'{s:<52}; {a:05X}  {R.p[a:a + i.size].hex()}'
    return s + ('  ' + '; '.join(c) if c else '')


def dados(a, fim):
    """trecho sem codigo: scripts, tabelas de ponteiros, resto em dc.w"""
    out = []
    while a < fim:
        if a in SCR:
            t = SCR[a]; p = R.script(a, t); n = len(p)
            out.append(f'\n{rot(a)}:{"":<20}; {a:05X}  script de {t} bytes por passo, {n} passos')
            if t > 4: out.append(f'    dc.w    {n}')
            for x in p:
                cx = f'   caixa {x["caixa"]}' if t == 12 else ''
                out.append(f'    ; dur {x["dur"]:3d}  flags {x["flags"]}  dx {x["dx"]:4d}  dy {x["dy"]:4d}  quadro {x["quadro"]:4d}{cx}')
            b = a + 2 * (t > 4)
            for k in range(n): out.append('    dc.b    ' + ','.join(f'${v:02X}' for v in R.p[b:b + t])); b += t
            a = b; continue
        if a in T.tabs and len(T.tabs[a]) > 0:
            out.append(f'\n{TABNOME[a]}:{"":<12}; {a:05X}')
            for i, v in enumerate(T.tabs[a]):
                if a + 4 > fim: break
                if i and a in TABNOME: out.append(f'{TABNOME[a]}:{"":<12}; {a:05X}'); k0 = i
                elif not i: k0 = 0
                out.append(f'    dc.l    {rot(v):<44}; [{i - k0:02d}] ${v:05X}'); a += 4
            continue
        prox = min([x for x in PONTOS if x > a] + [fim]) if False else fim
        for x in PONTOS_ORD[__import__('bisect').bisect_right(PONTOS_ORD, a):]:
            prox = min(prox, x); break
        n = min(16, prox - a)
        if a & 1 or n == 1:
            out.append(f'    dc.b    ${R.p[a]:02X}{"":<40}; {a:05X}'); a += 1; continue
        n &= ~1
        s = '    dc.w    ' + ','.join(f'${R.w(a + k):04X}' for k in range(0, n, 2)); out.append(f'{s:<56}; {a:05X}'); a += n
    return out


PONTOS_ORD = sorted(set(SCR) | set(T.tabs))
# ---------------------------------------------------------------- pseudo-C
BLOCOS = {}
cur = None
for L in open(f'{TRAB}/decomp.c', errors='replace'):
    if L.startswith('//@@ '): cur = int(L[5:13], 16); BLOCOS[cur] = []
    elif cur is not None: BLOCOS[cur].append(L.rstrip('\n'))


def cident(k): return re.sub(r'\W+', '_', CAMPOS[k]).strip('_').upper()


def melhora(txt):
    txt = re.sub(r'\bsub_0([0-9a-f]{5})\b', lambda x: rot(int(x.group(1), 16)), txt)
    txt = re.sub(r'\bunaff_A6\b|\bin_A6\b', 'obj', txt); txt = re.sub(r'\bunaff_A5\b', 'a5', txt)
    txt = re.sub(r'\b_?(?:DAT|bRam|cRam|sRam|uRam|_DAT)_?ffff([0-9a-f]{4})\b', lambda x: RAM.get(int(x.group(1), 16), f'ram_{x.group(1).upper()}'), txt)

    def cp(x):
        v = int(x.group(2), 16) if x.group(2).startswith('0x') else int(x.group(2))
        return x.group(1) + (cident(v) if v in CAMPOS else x.group(2)) + x.group(3)
    txt = re.sub(r'(\bobj\[)(0x[0-9a-f]+|\d+)(\])', cp, txt)
    txt = re.sub(r'(\bobj \+ )(0x[0-9a-f]+|\d+)(\))', cp, txt)
    return txt


# ---------------------------------------------------------------- gravacao
ORD = sorted(T.code)
tot = collections.Counter(); indice = []
for ini, fim, d, arq, titulo in M.MODULOS:
    dest = os.path.join(OUT, d, 'codigo'); os.makedirs(dest, exist_ok=True)
    out = ['; ' + '=' * 100, f'; Golden Axe (Sega System 16B) - {titulo}', f'; ROM do 68000: ${ini:05X} a ${fim - 1:05X}',
           '; A6 = objeto em execucao; campos e variaveis identificados aparecem nos comentarios.', '; ' + '=' * 100]
    a = ini; nf = 0; ni = 0
    import bisect
    while a < fim:
        if a in T.code:
            if a in T.funcs or a in nome:
                nf += a in T.funcs
                out.append(f'\n; {"-" * 80}')
                if a in M.ROTINAS and M.ROTINAS[a][1]: out.append('; ' + M.ROTINAS[a][1])
                if a in T.orfaos: out.append('; Nenhuma referencia a esta rotina foi encontrada na ROM.')
                out.append(f'{rot(a)}:')
            elif a in alvo: out.append(f'{rot(a)}:')
            out.append(linha(a)); a += T.code[a]; ni += 1
        else:
            k = bisect.bisect_left(ORD, a); b = min(ORD[k] if k < len(ORD) else fim, fim)
            out += dados(a, b); a = b
    open(f'{dest}/{arq}.asm', 'w').write('\n'.join(out) + '\n')
    fs = [f for f in sorted(BLOCOS) if ini <= f < fim]
    cc = ['/*', f' * Golden Axe (Sega System 16B) - {titulo}', f' * Pseudo-C do Ghidra 12.1.3, ROM ${ini:05X} a ${fim - 1:05X}. Serve para leitura: nao compila.',
          ' * obj = registrador A6 (objeto em execucao); a5 = registrador A5.', ' */']
    corpo = []
    for f in fs:
        corpo.append(f'\n/* ${f:05X}' + (f'  {M.ROTINAS[f][1]}' if f in M.ROTINAS and M.ROTINAS[f][1] else '') + ' */')
        corpo.append(melhora('\n'.join(BLOCOS[f])).strip())
    txt = '\n'.join(corpo)
    for k in sorted(CAMPOS):
        if re.search(r'\b' + cident(k) + r'\b', txt): cc.append(f'#define {cident(k):<26} 0x{k:02X}')
    if fs: open(f'{dest}/{arq}.c', 'w').write('\n'.join(cc) + '\n' + txt + '\n')
    tot['ins'] += ni; tot['func'] += nf; tot['c'] += len(fs)
    indice.append([f'${ini:05X}', f'${fim - 1:05X}', d, arq, titulo, nf, len(fs), ni])
os.makedirs(f'{OUT}/06_motor', exist_ok=True)
with open(f'{OUT}/06_motor/mapa_do_programa.csv', 'w', newline='') as f:
    w = csv.writer(f); w.writerow(['inicio', 'fim', 'diretorio', 'arquivo', 'titulo', 'funcoes', 'funcoes_em_pseudo_c', 'instrucoes']); w.writerows(indice)
with open(f'{OUT}/06_motor/simbolos.csv', 'w', newline='') as f:
    w = csv.writer(f); w.writerow(['endereco', 'nome', 'explicacao'])
    for a in sorted(set(T.funcs) | set(nome)): w.writerow([f'${a:05X}', rot(a), M.ROTINAS.get(a, ('', ''))[1]])
print(dict(tot), 'instrucoes no tracado', len(T.code), 'funcoes', len(T.funcs), 'fora de modulo', sum(1 for a in T.code if not M.de(a)))

# ---------------------------------------------------------------- indice por tela: que modulos cada tela usa
vis = collections.defaultdict(collections.Counter)
for f in glob.glob(f'{CAP}/*/objetos.tsv'):
    for L in open(f):
        t, fa, b, h, s, p, q, k, n = L.rstrip().split('\t')
        if t == 'boot': continue
        t = 'bonus' if t == 'fase' and b != '0' else t
        vis[(t, int(fa) if t == 'fase' else None)][int(h, 16)] += int(n)
for dirn, tela, fase, titulo in M.TELAS:
    dest = f'{OUT}/01_telas/{dirn}/codigo'; os.makedirs(dest, exist_ok=True)
    out = [f'# Codigo de animacao: {titulo}', '', 'O codigo compartilhado aparece uma vez so, no diretorio do dono; os caminhos abaixo sao relativos a este diretorio.', '']
    prop = [m for m in M.MODULOS if m[2] == f'01_telas/{dirn}']
    if tela in ('fase', 'demo', 'bonus'): prop += [m for m in M.MODULOS if m[2] == '01_telas/fases_comum']
    out += ['## Rotinas da propria tela', '']
    out += [f'- [{m[3]}.asm]({os.path.relpath(f"{OUT}/{m[2]}/codigo/{m[3]}.asm", dest)}): {m[4]} (${m[0]:05X} a ${m[1] - 1:05X})' for m in prop] or ['- (sem rotina exclusiva)']
    hs = sorted(vis[(tela, fase)])
    if hs:
        out += ['', '## Objetos animados vistos na tela', '', '| objeto | manipulador | codigo |', '|---|---|---|']
        for h in hs:
            m = M.de(h)
            if m: out.append(f'| {rot(h)} | ${h:05X} | [{m[3]}.asm]({os.path.relpath(f"{OUT}/{m[2]}/codigo/{m[3]}.asm", dest)}) |')
    out += ['', '## Base comum', '', f'- [interpretadores de script]({os.path.relpath(f"{OUT}/06_motor/interpretadores/codigo/interpretadores_de_animacao.asm", dest)})',
            f'- [desenho dos sprites]({os.path.relpath(f"{OUT}/06_motor/objetos/codigo/desenho_dos_sprites.asm", dest)})',
            f'- [transicao em janela]({os.path.relpath(f"{OUT}/06_motor/transicoes/codigo/transicao_janela.asm", dest)})']
    open(f'{dest}/INDICE.md', 'w').write('\n'.join(out) + '\n')

# ---------------------------------------------------------------- que rotina e que estado usam cada script
rotulos = sorted((set(T.funcs) | set(nome) | alvo) & set(T.code))
refs = collections.defaultdict(set); est = collections.defaultdict(set)
POS = {a: i for i, a in enumerate(ORD)}


def estado_perto(a):
    """valor escrito em +$22 junto da escolha do script (mesmo bloco, ate 8 instrucoes de distancia)"""
    for passo, lim in ((-1, 8), (1, 6)):
        i = POS[a]
        for _ in range(lim):
            i += passo
            if not 0 <= i < len(ORD): break
            b = ORD[i]; o = INS[b]
            x = re.match(r'#\$([0-9a-f]+), \$22\(a6\)', o.op_str)
            if o.mnemonic.startswith('move.b') and x: return int(x.group(1), 16)
            if passo < 0 and (b in alvo and i != POS[a] - 1 and False or re.match(r'(bra|jmp|rts)', o.mnemonic)): break
            if passo > 0 and re.match(r'(bra|jmp|rts|b[a-z]{2}\b)', o.mnemonic): break
    return None


for a in ORD:
    t = lea_alvo(a) if INS[a].mnemonic.startswith(('lea', 'move')) else None
    if t in SCR:
        refs[t].add(rot(rotulos[bisect.bisect_right(rotulos, a) - 1]))
        e = estado_perto(a)
        if e is not None: est[t].add(e)
porm = collections.defaultdict(list)
for t in sorted(SCR):
    m = M.de(t)
    if not m: continue
    L = M.ESTADOS_JOGADOR if '_a_pe' in m[3] else M.ESTADOS_INIMIGO if m[2][-14:] in ('oldado_de_elmo', 'soldado_de_maca'[-14:]) or m[2].endswith(('amazona', 'esqueleto')) else None
    ne = ' '.join(f'{e}' + (f':{L[e]}' if L and e < len(L) else '') for e in sorted(est[t]))
    porm[(m[2], m[3])].append([f'script_{t:05X}', SCR[t], len(R.script(t, SCR[t])), ne, ' '.join(sorted(refs[t])) or '(por tabela de ponteiros)'])
for (d, arq), L in porm.items():
    with open(f'{OUT}/{d}/codigo/{arq}_scripts_por_estado.csv', 'w', newline='') as f:
        w = csv.writer(f); w.writerow(['script', 'bytes_por_passo', 'passos', 'estado_ativado_junto', 'rotulos_que_o_usam']); w.writerows(L)
