#!/usr/bin/env python3
"""Traduz o programa 68000 de Golden Axe para 65816 (SA-1).

Convencoes do codigo gerado
  pagina direta (I-RAM $0000): D0-D7 em $00+4n, A0-A6 em $20+4n (32 bits, palavra baixa primeiro)
  $40/$44 ponteiros de trabalho, $48 flag X, $4A flags salvos, $4C-$5F rascunho, $60 vetor de salto,
  $6F-$16F tabela "byte alto do endereco 68000 -> banco do SNES"
  DBR = $40: a RAM de trabalho $FFC000-$FFFFFF fica em $40:C000-$40:FFFF, com cada palavra em ordem 65816 (byte em endereco ^ 1)
  a pilha do 68000 vira a pilha do 65816; chamadas sao JSL/RTL
"""
import os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from analise import *
from asm816 import Cod, MUDA, monta

BROM = 0xC8                                                              # imagem do programa 68000 (palavras trocadas): bancos C8-CF
MAPA = {0x10: 0x41, 0x11: 0x42, 0x14: 0x43, 0x20: 0x40, 0xC4: 0x42, 0x1E: 0x42, 0x1F: 0x42, 0xFE: 0x42}      # video e portas
DESL = {0xC4: 0x4000, 0x1E: 0x8000, 0x1F: 0x9000, 0xFE: 0xC000}          # deslocamento dentro do banco (so acesso absoluto)
P1, P2, XF, FS, T0, T1, T2, T3, JV, TB = 0x40, 0x44, 0x48, 0x4A, 0x4C, 0x4E, 0x50, 0x52, 0x60, 0x70
def D(n): return 4 * n
def A(n): return 0x20 + 4 * n


for a in OPS:                                                            # A5/A6 sem conflito fora do modo de teste
    if a in ENT and not 0x5978 <= a < 0x7100 and not 0xC274 <= a < 0xC2C8:
        e = list(ENT[a])
        for k in (5, 6):
            h, p, v = e[k]
            e[k] = (0xFFFF if h is None else h, 0 if p is None else p, v)
        if 0xAE38 <= a <= 0xAE78: e[0] = constante(0x1F1000)               # comparador: A0 fixo
        if 0xABC2 <= a <= 0xAC02: e[0] = constante(0x1E0000)
        ENT[a] = tuple(e)
VIVA = vida(ENT)


def banco(hi):
    if hi in (0xFFFF, 0xFF): return 0x40
    if hi < 8: return BROM + hi
    return MAPA.get(hi, 0x42)


def fisico(v):
    """endereco 68000 constante -> endereco SNES de 24 bits (sem a troca de bytes)"""
    hi = v >> 16 & 0xFFFF
    if hi == 0xC4: return 0x424000 | (v >> 12 & 3) << 8 | v & 0xFF          # portas: $C4xyzz -> $42:4xzz
    return banco(hi) << 16 | (v + DESL.get(hi, 0)) & 0xFFFF


class Nao(Exception): pass


class Trad:
    def __init__(s, ganchos):
        s.c = Cod(); s.ganchos = ganchos; s.nl = 0; s.faltam = {}; s.jx = {}; s.sai = {}
        s.lideres = set(FUNC) | set(ENTIND)
        for a in OPS:
            x, c, r = sucs(a)
            if c is not None: s.lideres.add(x[0])
            elif len(x) > 1 or OPS[a].mn in ('bra', 'jmp') or a in GOTO: s.lideres |= set(x[:1])
        s.lideres.discard(IND)
        s.lideres |= {a for a in OPS if not any(b in OPS and b + OPS[b].n == a for b in (a - 2, a - 4, a - 6, a - 8, a - 10))}

    # ------------------------------------------------------------ emissao com acompanhamento do estado
    def zera(s): s.m = 16; s.x = s.y = None; s.ac = None; s.pol = 'n'; s.v0 = False; s.pin = set()

    def o(s, op, modo=None, v=0):
        s.c.o(op, modo, v, s.m == 8)
        if op in ('lda', 'adc', 'sbc', 'and', 'ora', 'eor', 'pla', 'txa', 'tya', 'xba', 'tdc', 'tsc') or modo == 'acc': s.ac = None
        if op in ('ldx', 'tax', 'inx', 'dex', 'plx', 'tyx', 'tsx'): s.x = None
        if op in ('ldy', 'tay', 'iny', 'dey', 'ply', 'txy'): s.y = None
        if op in ('cmp', 'sbc', 'cpx', 'cpy'): s.pol = 'i'
        if op in ('adc', 'asl', 'lsr', 'rol', 'ror', 'clc', 'sec'): s.pol = 'n'

    def m8(s):
        if s.m != 8: s.o('sep', 'rep', 0x20); s.m = 8

    def m16(s):
        if s.m != 16:
            s.o('rep', 'rep', 0x20); s.m = 16
            if s.ac and s.ac[0] != 'D': s.ac = None

    def larg(s, sz): s.m8() if sz == 'b' else s.m16()
    def lab(s): s.nl += 1; return f'.{s.nl}'
    def l(s, n): s.c.it.append(('l', n))
    def b(s, c, n): s.c.b(c, n)

    # ------------------------------------------------------------ registradores
    def muda_a(s, n, k=None):
        """An mudou (k = quanto foi somado, se conhecido)"""
        for r in 'xy':
            q = getattr(s, r)
            if q and q[0] == 'A' and q[1] == n: setattr(s, r, ('A', n, q[2] - k) if k is not None else None)
        if s.ac == ('A', n): s.ac = None

    def ld_a(s, n):
        s.m16()
        if s.ac != ('A', n): s.o('lda', 'dp', A(n)); s.ac = ('A', n)

    def soma_a(s, n, k, hi):
        """An += k"""
        s.m16()
        if k == 0: return
        if hi is not None or not s.live & AH(n):
            if abs(k) <= 2 and s.ac != ('A', n):
                for _ in range(abs(k)): s.o('inc' if k > 0 else 'dec', 'dp', A(n))
            else:
                s.ld_a(n)
                if k > 0: s.o('clc'); s.o('adc', 'imm', k)
                else: s.o('sec'); s.o('sbc', 'imm', -k)
                s.o('sta', 'dp', A(n))
            s.muda_a(n, k)
        else:
            s.ld_a(n); s.o('clc'); s.o('adc', 'imm', k); s.o('sta', 'dp', A(n)); L = s.lab()
            if k > 0: s.b('bcc', L); s.o('inc', 'dp', A(n) + 2)
            else: s.b('bcs', L); s.o('dec', 'dp', A(n) + 2)
            s.l(L); s.muda_a(n, k)

    def ld_d(s, n, sz='w'):
        s.larg(sz)
        if s.ac == ('D', n) or (sz == 'b' and s.ac == ('Db', n)): return
        s.o('lda', 'dp', D(n)); s.ac = ('D' if sz != 'b' else 'Db', n)

    def st_d(s, n, sz='w'):
        s.o('sta', 'dp', D(n)); s.ac = ('D' if s.m == 16 else 'Db', n)

    def mexeu_d(s, n):
        if s.ac in (('D', n), ('Db', n)): s.ac = None

    # ------------------------------------------------------------ enderecos efetivos
    def classe(s, x, sz):
        """0 = nao usa indice; 1 = so Y ou X (RAM); 2 = precisa de X; 3 = ponteiro geral"""
        if x[0] in ('m', '+', '-', 'x') and x[1] != 7:
            h = s.e[x[1]][0]
            if h is None: return 3
            if h in DESL: return 3
            return 1 if banco(h) == 0x40 else 2
        return 2 if x[0] == 'px' else 0

    def indice(s, n, off, sox=False):
        """X ou Y = An + algo; devolve (modo, deslocamento)"""
        for r in ('x',) if sox else ('x', 'y'):
            q = getattr(s, r)
            if q and q[0] == 'A' and q[1] == n and 0 <= off - q[2] < 0x3000: s.pin.add(r); return r, off - q[2]
        r = 'x' if 'x' not in s.pin else 'y'
        if r in s.pin or (sox and r != 'x'): raise Nao('sem indice livre')
        # guarda o que for mais util: se Y esta vago e X guarda A6, usa Y
        if not sox and r == 'x' and s.x and s.x[:2] == ('A', 6) and n != 6 and 'y' not in s.pin and s.pody: r = 'y'
        if off < 0:
            s.ld_a(n); s.o('clc'); s.o('adc', 'imm', off); s.o('ta' + r); setattr(s, r, ('A', n, off)); s.pin.add(r); return r, 0
        if s.ac == ('A', n) and s.m == 16: s.o('ta' + r)
        else: s.o('ld' + r, 'dp', A(n))
        setattr(s, r, ('A', n, 0)); s.pin.add(r); return r, off

    def aponta(s, p, bnk, n):
        """A = parte baixa ja calculada; monta ponteiro p com banco fixo ou o do registrador n"""
        s.o('sta', 'dp', p)
        if bnk is not None: s.o('lda', 'imm', bnk); s.o('sta', 'dp', p + 2)
        else:
            if 'x' in s.pin: raise Nao('X preso')
            s.o('ldx', 'dp', A(n) + 2); s.o('lda', 'dpx', TB); s.o('sta', 'dp', p + 2)
        return ('ind', p)

    def ea(s, x, sz, slot=0):
        t = x[0]; k = {'b': 1, 'w': 2, 'l': 4}[sz]; tb = sz == 'b'
        if t == 'd': return ('dp', D(x[1]))
        if t == 'a': return ('dp', A(x[1])) if x[1] != 7 else s.nao('a7')
        if t == '#': return ('imm', x[1])
        if t == 'abs':
            v = fisico(x[1]) ^ (1 if tb else 0)
            return ('abs', v & 0xFFFF) if v >> 16 == 0x40 else ('long', v)
        p = P1 if slot == 0 else P2
        if t == 'px':
            v = x[1]; s.m16()
            if x[2][0] != 'd': raise Nao('px a')
            s.ld_d(x[2][1])
            if 'x' in s.pin:
                s.o('clc'); s.o('adc', 'imm', v & 0xFFFF)
                if tb: s.o('eor', 'imm', 1)
                return s.aponta(p, BROM + (v >> 16), None)
            s.pin.add('x')
            if tb: s.o('clc'); s.o('adc', 'imm', v & 0xFFFF); s.o('eor', 'imm', 1); s.o('tax'); return ('longx', BROM + (v >> 16) << 16)
            s.o('tax'); return ('longx', (BROM << 16) + v)
        n = x[1]
        if n == 7:
            if t == 'm': return ('sr', 1 + x[2])
            raise Nao('pilha em ea')
        hi, par, vc = s.e[n]
        if t == 'm' and hi in DESL and vc is not None: return s.ea(('abs', vc + x[2]), sz, slot)
        cl = s.classe(x, sz); off = 0
        if t == 'm': off = x[2]
        if t == '-': s.soma_a(n, -k, hi); par = None if par is None else (par ^ k & 1)
        if t == 'x':
            s.ld_a(n); r = x[3]; s.o('clc'); s.o('adc', 'dp', D(r[1]) if r[0] == 'd' else A(r[1])); vai = cl == 3
            if vai:                                                      # leva o vai-um para o banco
                s.o('sta', 'dp', p); s.o('lda', 'dp', A(n) + 2); s.o('adc', 'imm', 0)
                if 'x' in s.pin: raise Nao('X preso')
                s.o('tax'); s.o('lda', 'dpx', TB); s.o('sta', 'dp', p + 2)
                if x[2] or tb:
                    s.o('lda', 'dp', p)
                    if x[2]: s.o('clc'); s.o('adc', 'imm', x[2])
                    if tb: s.o('eor', 'imm', 1)
                    s.o('sta', 'dp', p)
                return ('ind', p)
            of = x[2]
            if tb or of < 0:
                if of: s.o('clc'); s.o('adc', 'imm', of); of = 0
                if tb: s.o('eor', 'imm', 1)
            r = 'x' if 'x' not in s.pin else 'y'
            if cl == 2 and r == 'y': 
                if of: s.o('clc'); s.o('adc', 'imm', of)
                return s.aponta(p, banco(hi), n)
            if r in s.pin: raise Nao('indices presos')
            s.pin.add(r); s.o('ta' + r); return ('abs' + r, of) if cl == 1 else ('longx', banco(hi) << 16 | of)
        # (An), d(An), (An)+, -(An)
        if hi is not None and hi in DESL: raise Nao('regiao com deslocamento')
        if tb and par is None or cl == 3 or (cl == 2 and 'x' in s.pin):
            s.ld_a(n)
            if off: s.o('clc'); s.o('adc', 'imm', off)
            if tb: s.o('eor', 'imm', 1)
            if cl == 1 or (cl == 2 and 'x' not in s.pin):
                r = 'x' if 'x' not in s.pin and not (cl == 1 and s.x and s.x[:2] == ('A', 6) and 'y' not in s.pin and s.pody) else 'y'
                if r in s.pin: raise Nao('indices presos')
                s.o('ta' + r); s.pin.add(r); d = ('abs' + r, 0) if cl == 1 else ('longx', banco(hi) << 16)
            else: d = s.aponta(p, banco(hi) if hi is not None else None, n)
            if t == '+': s.soma_a(n, k, hi)
            return d
        if tb: off = (off ^ 1) if par == 0 else (off - 1 if off % 2 == 0 else off + 1)
        r, of = s.indice(n, off, cl == 2)
        if cl == 2:
            ref = banco(hi) << 16
            d = ('longx', ref + of)
        else: d = ('abs' + r, of)
        if t == '+': s.soma_a(n, k, hi)
        return d

    def nao(s, m): raise Nao(m)

    def par_ea(s, src, dst, sz):
        """avalia os dois operandos na ordem que deixa os indices disponiveis"""
        cs, cd = s.classe(src, sz), s.classe(dst, sz)
        mesmo = src[0] in ('+', '-') and dst[0] in ('m', '+', '-', 'x') and src[1] == dst[1]
        s.pody = cs < 2 or cd < 2
        if cd > cs and not mesmo: d = s.ea(dst, sz, 1); return s.ea(src, sz, 0), d
        f = s.ea(src, sz, 0); return f, s.ea(dst, sz, 1)

    def parte(s, d, qual):
        """palavra alta ('hi') ou baixa ('lo') de um operando longo"""
        m, v = d
        if m == 'imm': return ('imm', (v >> 16 if qual == 'hi' else v) & 0xFFFF)
        if m == 'dp': return ('dp', v + 2 * (qual == 'hi'))
        if m == 'ind':
            if qual == 'hi': return d
            if s.y != ('K', 2):
                if 'y' in s.pin: raise Nao('Y preso')
                s.o('ldy', 'imm', 2); s.y = ('K', 2)
            return ('indy', v)
        return (m, v + 2 * (qual == 'lo'))

    def usa(s, op, d):
        """op com operando; 'imm' ajustado a largura"""
        if d[0] == 'imm': s.o(op, 'imm', d[1] & (0xFF if s.m == 8 else 0xFFFF))
        else: s.o(op, d[0], d[1])

    # ------------------------------------------------------------ flags
    def logica(s):
        """fim de operacao logica: C = V = 0"""
        if s.f & C: s.o('clc')
        if s.f & V: s.v0 = True
        s.v0 = True; s.pol = 'n'

    def nz32(s, lo, hi):
        """N e Z de um valor de 32 bits (operandos dp/mem)"""
        s.m16()
        if not s.f & (N | Z): return
        if not s.f & Z: s.usa('lda', hi); return
        if not s.f & N: s.usa('lda', hi); s.usa('ora', lo); return
        L = s.lab(); s.usa('lda', hi); s.b('bne', L); s.usa('lda', lo); s.b('beq', L); s.o('lda', 'imm', 1); s.l(L); s.ac = None

    def normaliza_c(s):
        """deixa C com o sentido do 68000 sem mexer em N, Z e V"""
        if s.pol == 'n': return
        s.m8(); s.o('php'); s.o('pla'); s.o('eor', 'imm', 1); s.o('pha'); s.o('plp'); s.pol = 'n'; s.ac = None

    # ------------------------------------------------------------ instrucoes
    def i_move(s, o):
        a, b = o.ops; z = o.sz
        if b[0] == 'ccr':
            v = a[1]
            if s.f & X:
                if s.f & Z: s.nao('ccr X e Z')
                s.m16(); s.o('lda', 'imm', v >> 4 & 1); s.o('sta', 'dp', XF); s.ac = None
            if s.f & Z: s.o('lda', 'imm', 0 if v & 4 else 1)
            if s.f & C: s.o('sec' if v & 1 else 'clc')
            s.pol = 'n'; return
        if b[0] == 'sr': return
        if b == ('-', 7):
            if z == 'l':
                d = s.ea(a, z); s.m16()
                s.usa('lda', s.valor_hi(a, d)); s.o('pha'); s.usa('lda', s.parte(d, 'lo')); s.o('pha')
                if s.f & 3: s.nao('flags push l')
            else: d = s.ea(a, z); s.larg(z); s.carrega(d, a, z); s.o('pha'); s.logica()
            return
        if a == ('+', 7):
            if b[0] == 'd':
                s.m16(); s.o('pla'); s.st_d(b[1])
                if z == 'l': s.o('pla'); s.o('sta', 'dp', D(b[1]) + 2)
                if z == 'l' and s.f & 3: s.nao('flags pop')
            else: d = s.ea(b, z, 1); s.m16(); s.o('pla'); s.usa('sta', d); s.logica(); z == 'l' and s.nao('pop l mem')
            s.logica(); return
        if a[0] in ('m',) and a[1] == 7:
            s.m16(); s.o('lda', 'sr', 1); s.st_d(b[1]); s.logica(); return
        if z == 'l': return s.move_l(a, b)
        f, d = s.par_ea(a, b, z); s.larg(z)
        if a[0] == '#' and not s.f & 3 and a[1] & (0xFF if z == 'b' else 0xFFFF) == 0 and d[0] in ('dp', 'abs', 'absx'):
            s.o('stz', *d)
            if b[0] == 'd': s.mexeu_d(b[1])
            s.logica(); return
        s.carrega(f, a, z, s.f & 3)
        s.usa('sta', d)
        if b[0] == 'd': s.ac = ('D' if z == 'w' else 'Db', b[1])
        s.logica()

    def carrega(s, f, x, z, flags=0):
        """A = operando; reaproveita o acumulador quando ja contem o registrador"""
        if x[0] == 'd' and not flags and (s.ac == ('D', x[1]) or z == 'b' and s.ac == ('Db', x[1])): return
        s.usa('lda', f)
        if x[0] == 'd': s.ac = ('D' if z == 'w' else 'Db', x[1])

    def valor_hi(s, x, d):
        """palavra alta de um operando longo; ponteiros de regiao conhecida viram constante"""
        if x[0] == 'a' and s.e[x[1]][0] is not None: return ('imm', s.e[x[1]][0])
        return s.parte(d, 'hi')

    def move_l(s, a, b):
        f, d = s.par_ea(a, b, 'l'); s.m16()
        hv = b[0] != 'd' or s.live & DH(b[1]) or s.f & 3
        if a[0] == '#' and a[1] == 0 and d[0] in ('dp', 'abs', 'absx'):
            s.o('stz', *s.parte(d, 'lo')); hv and s.o('stz', *s.parte(d, 'hi'))
            if b[0] == 'd': s.mexeu_d(b[1])
            if s.f & 3: s.o('lda', 'imm', 0)
            s.logica(); return
        fl, dl = s.parte(f, 'lo'), s.parte(d, 'lo')
        if a[0] == 'd': s.carrega(fl, a, 'w')
        else: s.usa('lda', fl)
        s.usa('sta', dl)
        if b[0] == 'd': s.ac = ('D', b[1])
        if hv:
            h = s.valor_hi(a, f); s.usa('lda', h); s.usa('sta', s.parte(d, 'hi'))
        if s.f & Z: s.nz32(dl if d[0] != 'ind' else fl, s.parte(d, 'hi') if d[0] != 'ind' else s.parte(f, 'hi'))
        s.logica()

    def i_moveq(s, o):
        v = o.ops[0][1] & 0xFF; v = v | 0xFF00 if v & 0x80 else v; n = o.ops[1][1]; s.m16(); h = s.live & DH(n)
        if v == 0 and not s.f & 3:
            s.o('stz', 'dp', D(n)); h and s.o('stz', 'dp', D(n) + 2); s.mexeu_d(n)
        else:
            if h and v & 0x8000: s.o('lda', 'imm', 0xFFFF); s.o('sta', 'dp', D(n) + 2)
            elif h: s.o('stz', 'dp', D(n) + 2)
            s.o('lda', 'imm', v); s.st_d(n)
        s.logica()

    def i_lea(s, o):
        x, (_, n) = o.ops; hv = s.live & AH(n) and True; s.m16()
        if n == 7: s.o('ldx', 'imm', 0x07FF); s.o('txs'); return
        r = s.regs_hi
        if x[0] == 'abs':
            s.o('lda', 'imm', x[1] & 0xFFFF); s.o('sta', 'dp', A(n)); s.muda_a(n); s.ac = ('A', n)
            if hv:
                if x[1] >> 16: s.o('lda', 'imm', x[1] >> 16); s.o('sta', 'dp', A(n) + 2)
                else: s.o('stz', 'dp', A(n) + 2)
            return
        if x[0] == 'px':
            s.ld_d(x[2][1]); s.o('clc'); s.o('adc', 'imm', x[1] & 0xFFFF); s.o('sta', 'dp', A(n)); s.muda_a(n)
            if hv: s.o('lda', 'imm', x[1] >> 16); s.o('adc', 'imm', 0); s.o('sta', 'dp', A(n) + 2)
            return
        b = x[1]; k = x[2]; hb = s.e[b][0]
        if x[0] == 'm':
            if b == n: s.soma_a(n, k, hb if not hv else hb); return
            s.ld_a(b)
            if k: s.o('clc'); s.o('adc', 'imm', k)
            s.o('sta', 'dp', A(n)); s.muda_a(n)
            if hv:
                if hb is not None: s.o('lda', 'imm', hb)
                else: s.o('lda', 'dp', A(b) + 2); k and s.o('adc', 'imm', 0 if k > 0 else 0xFFFF)
                s.o('sta', 'dp', A(n) + 2)
            return
        s.ld_a(b); q = x[3]
        if k: s.o('clc'); s.o('adc', 'imm', k)
        s.o('clc'); s.o('adc', 'dp', D(q[1]) if q[0] == 'd' else A(q[1])); s.o('sta', 'dp', A(n)); s.muda_a(n)
        if hv:
            if s.ate(o)[n][0] is not None and hb is not None: s.o('lda', 'imm', hb)
            elif x[4] == 'l': s.o('lda', 'dp', A(b) + 2); s.o('adc', 'dp', D(q[1]) + 2)
            else:
                s.o('lda', 'dp', A(b) + 2); s.o('adc', 'imm', 0)
            s.o('sta', 'dp', A(n) + 2)

    def ate(s, o): return transf(o.a, s.e)
    regs_hi = None

    def i_movea(s, o):
        x, (_, n) = o.ops; z = o.sz; hv = s.live & AH(n); s.m16()
        if x == ('+', 7):
            s.o('pla'); s.o('sta', 'dp', A(n)); s.muda_a(n)
            if z == 'l': s.o('pla'); s.o('sta', 'dp', A(n) + 2)
            elif hv: s.o('lda', 'imm', 0xFFFF); s.o('sta', 'dp', A(n) + 2)
            return
        if x[0] == 'm' and x[1] == 7:
            s.o('lda', 'sr', 3); s.o('sta', 'dp', A(n) + 2); s.o('lda', 'sr', 1); s.o('sta', 'dp', A(n)); s.muda_a(n); return
        if x == ('a', 7): s.nao('a7')
        if z == 'w':
            d = s.ea(x, 'w'); s.carrega(d, x, 'w') if x[0] == 'd' else s.usa('lda', d); s.o('sta', 'dp', A(n)); s.muda_a(n)
            s.ac = ('A', n)
            if hv:
                k = x[1] & 0xFFFF if x[0] == '#' else 0x8000
                s.o('lda', 'imm', 0xFFFF if k & 0x8000 else 0); s.o('sta', 'dp', A(n) + 2)
            return
        d = s.ea(x, 'l')
        if hv: s.usa('lda', s.valor_hi(x, d)); lo = s.parte(d, 'lo')
        if hv and x[0] in ('m', '+', 'x') and x[1] == n: s.o('pha')
        elif hv: s.o('sta', 'dp', A(n) + 2)
        s.usa('lda', s.parte(d, 'lo')); s.o('sta', 'dp', A(n)); s.muda_a(n); s.ac = ('A', n)
        if hv and x[0] in ('m', '+', 'x') and x[1] == n: s.o('pla'); s.o('sta', 'dp', A(n) + 2)

    def i_movem(s, o):
        a, b = o.ops; z = o.sz; s.m16()
        def rg(t, n): return D(n) if t == 'd' else A(n)
        if a[0] == 'lista':
            if b == ('-', 7):
                for t, n in reversed(a[1]):
                    if z == 'l':
                        h = s.e[n][0] if t == 'a' else None
                        if h is not None: s.o('lda', 'imm', h)
                        else: s.o('lda', 'dp', rg(t, n) + 2)
                        s.o('pha')
                    s.o('lda', 'dp', rg(t, n)); s.o('pha')
                return
            if b[0] == '-': s.nao('movem -')
            for i, (t, n) in enumerate(a[1]):
                k = i * (4 if z == 'l' else 2); y = ('m', b[1], b[2] + k) if b[0] == 'm' else ('abs', b[1] + k)
                s.pin = set(); d = s.ea(y, z)
                if z == 'l': s.o('lda', 'dp', rg(t, n)); s.usa('sta', s.parte(d, 'lo')); s.o('lda', 'dp', rg(t, n) + 2); s.usa('sta', s.parte(d, 'hi'))
                else: s.o('lda', 'dp', rg(t, n)); s.usa('sta', d)
            return
        for t, n in b[1]:
            if a == ('+', 7):
                s.o('pla'); s.o('sta', 'dp', rg(t, n))
                if z == 'l': s.o('pla'); s.o('sta', 'dp', rg(t, n) + 2)
                elif s.live & (DH(n) if t == 'd' else AH(n)):
                    L = s.lab(); s.o('ldy', 'imm', 0); s.o('ora', 'imm', 0); s.b('bpl', L); s.o('dey'); s.l(L); s.o('sty', 'dp', rg(t, n) + 2)
            else: s.nao('movem mem')
            if t == 'a': s.muda_a(n)
            else: s.mexeu_d(n)

    def i_tst(s, o):
        x = o.ops[0]; z = o.sz; d = s.ea(x, z)
        if z == 'l': s.nz32(s.parte(d, 'lo'), s.parte(d, 'hi'))
        else: s.larg(z); s.f & 3 and s.carrega(d, x, z, 1)
        s.logica()

    def i_clr(s, o):
        x = o.ops[0]; z = o.sz; d = s.ea(x, z); s.larg(z); L = [d]
        if z == 'l': L = [s.parte(d, 'lo')] + ([s.parte(d, 'hi')] if x[0] != 'd' or s.live & DH(x[1]) else [])
        if d[0] in ('dp', 'abs', 'absx'):
            for q in L: s.o('stz', *q)
            if s.f & 3: s.o('lda', 'imm', 0)
        else:
            s.o('lda', 'imm', 0)
            for q in L: s.usa('sta', q)
        if x[0] == 'd': s.mexeu_d(x[1])
        s.logica()

    def alu(s, op, o, a, b):
        """b = b op a, em .b/.w/.l"""
        z = o.sz; logic = op in ('and', 'ora', 'eor')
        if b[0] == 'a': return s.alu_a(op, o, a, b)
        f, d = s.par_ea(a, b, z)
        if z == 'l':
            s.m16(); hv = b[0] != 'd' or s.live & DH(b[1]) or s.f
            for q in ('lo', 'hi') if hv else ('lo',):
                dq = s.parte(d, q)
                s.usa('lda', dq)
                if not logic and q == 'lo': s.o('clc' if op == 'adc' else 'sec')
                s.usa(op, s.valor_hi(a, f) if q == 'hi' else s.parte(f, 'lo')); s.usa('sta', dq)
            if b[0] == 'd': s.ac = None
            if s.f & Z:
                if s.f & (C | V) and not logic: s.nao('flags add.l')
                s.nz32(s.parte(d, 'lo'), s.parte(d, 'hi'))
            s.fim_alu(op, logic); return
        s.larg(z)
        # soma/subtracao de 1 direto na memoria
        if op in ('adc', 'sbc') and a[0] == '#' and a[1] in (1, 2) and not s.f & (C | V | X) and d[0] in ('dp', 'abs', 'absx') and not (a[1] == 2 and d[0] != 'dp') and not (b[0] == 'd' and s.ac in (('D', b[1]), ('Db', b[1]))):
            for _ in range(a[1]): s.o('inc' if op == 'adc' else 'dec', *d)
            if b[0] == 'd': s.mexeu_d(b[1])
            return
        comut = op != 'sbc'
        if comut and a[0] == 'd' and b[0] != 'd' and s.ac in (('D', a[1]),) and z == 'w':
            f, dd = d, d
        else:
            dd = d
            if b[0] == 'd': s.ld_d(b[1], z)
            else: s.usa('lda', d)
        if not logic:
            if a[0] == '#' and a[1] & (255 if z == 'b' else 65535) == 1 and not s.f & (C | V | X): s.o('inc' if op == 'adc' else 'dec', 'acc')
            else: s.o('clc' if op == 'adc' else 'sec'); s.usa(op, f)
        else: s.usa(op, f)
        s.usa('sta', dd)
        if b[0] == 'd': s.ac = ('D' if z == 'w' else 'Db', b[1])
        s.fim_alu(op, logic)

    def fim_alu(s, op, logic):
        if logic: s.logica()
        else:
            s.pol = 'n' if op == 'adc' else 'i'; s.v0 = False
            if s.f & X: s.guarda_x()

    def guarda_x(s):
        """X = C"""
        if s.f & (N | Z | V | C): s.nao('X e outros flags')
        s.m16(); s.o('lda', 'imm', 0); s.o('rol', 'acc')
        if s.pol0 == 'i': s.o('eor', 'imm', 1)
        s.o('sta', 'dp', XF)

    @property
    def pol0(s): return s._p
    def alu_a(s, op, o, a, b):
        """adda/suba/addq em registrador A: soma em 32 bits, sem flags"""
        n = b[1]; hi = s.e[n][0] if n != 7 else None
        if n == 7:
            if a[0] == '#' and a[1] == 4 and op == 'adc': s.m8(); s.o('pla'); s.m16(); s.o('pla'); return      # descarta o endereco de retorno (3 bytes)
            s.nao('a7')
        hv = s.live & AH(n) and s.ate(o)[n][0] is None
        if a[0] == '#': return s.soma_a(n, a[1] if op == 'adc' else -a[1], hi if not hv else None)
        f = s.ea(a, o.sz); s.m16()
        s.ld_a(n); s.o('clc' if op == 'adc' else 'sec'); s.usa(op, s.parte(f, 'lo') if o.sz == 'l' else f); s.o('sta', 'dp', A(n)); s.muda_a(n)
        if hv:
            if o.sz == 'l': s.o('lda', 'dp', A(n) + 2); s.usa(op, s.parte(f, 'hi')); s.o('sta', 'dp', A(n) + 2)
            else:
                # extensao do sinal do operando de 16 bits
                L, M = s.lab(), s.lab(); s.o('php'); s.usa('lda', f); s.b('bpl', L); s.o('plp'); s.o('lda', 'dp', A(n) + 2); s.o(op, 'imm', 0xFFFF); s.b('bra', M)
                s.l(L); s.o('plp'); s.o('lda', 'dp', A(n) + 2); s.o(op, 'imm', 0); s.l(M); s.o('sta', 'dp', A(n) + 2)

    def i_add(s, o): s.alu('adc', o, *o.ops)
    i_addi = i_addq = i_adda = i_add
    def i_sub(s, o): s.alu('sbc', o, *o.ops)
    i_subi = i_subq = i_suba = i_sub
    def i_and(s, o): s.alu('and', o, *o.ops)
    i_andi = i_and
    def i_or(s, o): s.alu('ora', o, *o.ops)
    i_ori = i_or
    def i_eor(s, o): s.alu('eor', o, *o.ops)
    i_eori = i_eor

    def i_cmp(s, o):
        a, b = o.ops; z = o.sz
        if b[0] == 'a' and z == 'w': s.nao('cmpa.w') if s.f & ~(Z | C | N | V) else None
        f, d = s.par_ea(a, b, z)
        if z == 'l':
            s.m16(); fl, dl = s.parte(f, 'lo'), s.parte(d, 'lo')
            if not s.f & (N | V | C):
                L = s.lab(); s.usa('lda', dl); s.usa('cmp', fl); s.b('bne', L); s.usa('lda', s.valor_hi(b, d)); s.usa('cmp', s.valor_hi(a, f)); s.l(L); s.pol = 'i'; return
            if s.f & (N | V): s.nao('cmp.l com sinal')
            L = s.lab(); s.usa('lda', s.valor_hi(b, d)); s.usa('cmp', s.valor_hi(a, f)); s.b('bne', L); s.usa('lda', dl); s.usa('cmp', fl); s.l(L); s.ac = None; s.pol = 'i'; return
        s.larg(z); fz = 255 if z == 'b' else 65535
        if a[0] == '#' and a[1] & fz == 0 and not s.f & (C | V): s.carrega(d, b, z, 1); s.pol = 'n'; s.v0 = True; return
        if b[0] == 'd': s.ld_d(b[1], z)
        else: s.usa('lda', d)
        if s.f & V: s.o('sec'); s.usa('sbc', f)
        else: s.usa('cmp', f)
        s.v0 = False; s.pol = 'i'
    i_cmpi = i_cmpa = i_cmpm = i_cmp

    def i_neg(s, o):
        x = o.ops[0]; d = s.ea(x, o.sz); s.larg(o.sz)
        if o.sz == 'l':
            for k, q in enumerate(('lo', 'hi')): s.o('lda', 'imm', 0); k or s.o('sec'); s.usa('sbc', s.parte(d, q)); s.usa('sta', s.parte(d, q))
            if s.f: s.nao('neg.l flags')
        else:
            if x[0] == 'd' and s.ac == ('D', x[1]) and s.m == 16 and not s.f & (C | V | X): s.o('eor', 'imm', 0xFFFF); s.o('inc', 'acc')
            else: s.o('lda', 'imm', 0); s.o('sec'); s.usa('sbc', d)
            s.usa('sta', d)
        if x[0] == 'd': s.ac = ('D' if o.sz == 'w' else 'Db', x[1]) if o.sz != 'l' else None
        s.pol = 'i'; s.v0 = False
        if s.f & X: s.guarda_x()

    def i_not(s, o):
        x = o.ops[0]; d = s.ea(x, o.sz); s.larg(o.sz); s.carrega(d, x, o.sz); s.o('eor', 'imm', 0xFF if o.sz == 'b' else 0xFFFF); s.usa('sta', d)
        if x[0] == 'd': s.ac = ('D' if o.sz == 'w' else 'Db', x[1])
        s.logica()

    def i_ext(s, o):
        n = o.ops[0][1]
        if o.sz == 'w':
            s.ld_d(n, 'w') if s.ac == ('D', n) or s.m == 16 or True else None
            s.o('and', 'imm', 0xFF); s.o('eor', 'imm', 0x80); s.o('sec'); s.o('sbc', 'imm', 0x80); s.st_d(n)
        else:
            if s.live & DH(n) or s.f:
                L = s.lab(); s.o('ldy', 'imm', 0); s.m16(); s.o('lda', 'dp', D(n)); s.b('bpl', L); s.o('dey'); s.l(L); s.o('sty', 'dp', D(n) + 2)
                if s.f & 3: s.o('lda', 'dp', D(n))
                s.y = None; s.ac = ('D', n)
        s.logica()

    def i_swap(s, o):
        n = o.ops[0][1]; s.m16(); s.o('ldy', 'dp', D(n) + 2); s.ld_d(n); s.o('sta', 'dp', D(n) + 2); s.o('sty', 'dp', D(n)); s.ac = None
        if s.f & 3: s.nz32(('dp', D(n)), ('dp', D(n) + 2))
        s.logica()

    def i_exg(s, o):
        def rg(x): return D(x[1]) if x[0] == 'd' else A(x[1])
        a, b = o.ops; s.m16()
        s.o('ldy', 'dp', rg(b)); s.o('lda', 'dp', rg(a)); s.o('sta', 'dp', rg(b)); s.o('sty', 'dp', rg(a))
        h = [x[0] == 'd' or s.e[x[1]][0] is None or True for x in (a, b)]
        if s.live & ((DH(a[1]) if a[0] == 'd' else AH(a[1])) | (DH(b[1]) if b[0] == 'd' else AH(b[1]))):
            s.o('ldy', 'dp', rg(b) + 2); s.o('lda', 'dp', rg(a) + 2); s.o('sta', 'dp', rg(b) + 2); s.o('sty', 'dp', rg(a) + 2)
        for x in (a, b): s.muda_a(x[1]) if x[0] == 'a' else s.mexeu_d(x[1])
        s.ac = None

    def bit(s, o, op):
        k, x = o.ops; reg = x[0] == 'd'
        if k[0] == '#':
            n = k[1] & (31 if reg else 7)
            if reg:
                s.m16(); d = ('dp', D(x[1]) + 2 * (n >= 16)); m = 1 << n % 16
            elif x[0] == '#': s.nao('btst imm')
            else: d = s.ea(x, 'b'); s.m8(); m = 1 << n
            if op == 'btst':
                if reg and n < 16: s.ld_d(x[1]) if s.ac != ('D', x[1]) else None
                else: s.usa('lda', d)
                if s.f & N: s.nao('btst N')
                if s.f & Z: s.o('and', 'imm', m)
                return
            s.usa('lda', d)
            if s.f & Z: s.o('tay')
            tudo = 0xFF if s.m == 8 else 0xFFFF
            s.o({'bset': 'ora', 'bclr': 'and', 'bchg': 'eor'}[op], 'imm', m if op != 'bclr' else tudo ^ m); s.usa('sta', d)
            if s.f & Z: s.o('tya'); s.o('and', 'imm', m)
            if reg: s.mexeu_d(x[1])
            return
        # bit em registrador
        s.ld_d(k[1]); s.o('and', 'imm', 31 if reg else 7)
        if reg:
            if op != 'btst':
                if op != 'bset' or s.f: s.nao(op + ' dn,dn')
                L, M = s.lab(), s.lab(); s.o('tay'); s.o('lda', 'imm', 1); s.o('cpy', 'imm', 0); s.b('beq', M); s.l(L); s.o('asl', 'acc'); s.o('dey'); s.b('bne', L); s.l(M); s.o('ora', 'dp', D(x[1])); s.st_d(x[1]); return
            L, M = s.lab(), s.lab(); s.o('tay'); s.o('lda', 'dp', D(x[1]) + 2); s.o('sta', 'dp', T0); s.o('lda', 'dp', D(x[1])); s.o('cpy', 'imm', 0); s.b('beq', M); s.l(L); s.o('lsr', 'dp', T0); s.o('ror', 'acc'); s.o('dey'); s.b('bne', L)
            s.l(M); s.o('and', 'imm', 1); return
        L, M = s.lab(), s.lab(); s.o('tay'); s.o('lda', 'imm', 1); s.o('cpy', 'imm', 0); s.b('beq', M); s.l(L); s.o('asl', 'acc'); s.o('dey'); s.b('bne', L); s.l(M); s.o('sta', 'dp', T1)
        if op == 'bclr': s.o('eor', 'imm', 0xFFFF); s.o('sta', 'dp', T2)
        s.pody = True; d = s.ea(x, 'b'); s.m8(); s.usa('lda', d)
        if op == 'btst': s.o('and', 'dp', T1); return
        if s.f & Z: s.o('sta', 'dp', T3)
        s.o({'bset': 'ora', 'bclr': 'and', 'bchg': 'eor'}[op], 'dp', T1 if op != 'bclr' else T2); s.usa('sta', d)
        if s.f & Z: s.o('lda', 'dp', T3); s.o('and', 'dp', T1)

    def i_btst(s, o): s.bit(o, 'btst')
    def i_bset(s, o): s.bit(o, 'bset')
    def i_bclr(s, o): s.bit(o, 'bclr')
    def i_bchg(s, o): s.bit(o, 'bchg')

    def i_tas(s, o):
        d = s.ea(o.ops[0], 'b'); s.m8(); s.usa('lda', d); s.o('tay') if s.f & 3 else None; s.o('ora', 'imm', 0x80); s.usa('sta', d)
        if s.f & 3: s.o('tya')
        s.logica()

    def desl(s, o):
        mn = o.mn
        if len(o.ops) == 1: k, x = ('#', 1), o.ops[0]
        else: k, x = o.ops
        z = o.sz; s.larg(z); r = x[0] == 'd'
        if not r: d = s.ea(x, z)
        if k[0] == '#':
            q = k[1] or 8
            if z == 'l': return s.desl_l(mn, q, x[1])
            s.ld_d(x[1], z) if r else s.usa('lda', d)
            largura = 8 if z == 'b' else 16; feito = False
            if z == 'w' and q >= 8 and mn in ('lsl', 'asl', 'lsr') and not s.f & (C | X):
                if mn == 'lsr': s.o('xba'); s.o('and', 'imm', 0xFF)
                else: s.o('and', 'imm', 0xFF); s.o('xba')
                q -= 8; feito = q == 0
            elif z == 'w' and q >= 5 and mn in ('rol', 'ror') and not s.f & C:
                s.o('xba'); q = (q - 8) if mn == 'ror' else (q - 8); feito = q == 0
                if q < 0: q = -q; mn = {'rol': 'ror', 'ror': 'rol'}[mn]
            for _ in range(q):
                if mn in ('lsl', 'asl'): s.o('asl', 'acc')
                elif mn == 'lsr': s.o('lsr', 'acc')
                elif mn == 'asr': s.o('cmp', 'imm', 0x80 if z == 'b' else 0x8000); s.o('ror', 'acc')
                elif mn == 'rol': s.o('asl', 'acc'); s.o('adc', 'imm', 0)
                elif mn == 'ror':
                    L = s.lab(); s.o('lsr', 'acc'); s.b('bcc', L); s.o('ora', 'imm', 0x80 if z == 'b' else 0x8000); s.l(L)
            s.st_d(x[1], z) if r else s.usa('sta', d)
            if feito and s.f & 3: s.o('ora', 'imm', 0); s.ac = ('D', x[1])
            if mn == 'rol' and s.f & C and q: s.o('lsr', 'acc'); s.ac = None; s.f & 3 and s.nao('rol C e NZ')
            if s.f & 3 and mn == 'ror' and not feito: s.o('ora', 'imm', 0); s.ac = ('D', x[1])
        else:
            if s.f & C or z == 'l' and mn not in ('lsr', 'lsl', 'asl', 'asr'): s.nao('desl reg')
            s.ld_d(k[1]); s.o('and', 'imm', 63); s.o('tay'); s.larg(z)
            if z == 'l':
                L, M = s.lab(), s.lab(); s.o('cpy', 'imm', 0); s.b('beq', M); s.l(L); s.um_l(mn, x[1]); s.o('dey'); s.b('bne', L); s.l(M); s.ac = None; s.f & 3 and s.nz32(('dp', D(x[1])), ('dp', D(x[1]) + 2)); s.logica(); return
            s.o('lda', 'dp', D(x[1])); L, M = s.lab(), s.lab(); s.o('cpy', 'imm', 0); s.b('beq', M); s.l(L)
            if mn in ('lsl', 'asl'): s.o('asl', 'acc')
            elif mn == 'lsr': s.o('lsr', 'acc')
            elif mn == 'asr': s.o('cmp', 'imm', 0x80 if z == 'b' else 0x8000); s.o('ror', 'acc')
            elif mn == 'rol': s.o('asl', 'acc'); s.o('adc', 'imm', 0)
            else: s.nao('ror reg')
            s.o('dey'); s.b('bne', L); s.l(M); s.o('ora', 'imm', 0); s.st_d(x[1], z)
        s.pol = 'n'; s.v0 = True
        if s.f & X: s.guarda_x()

    def um_l(s, mn, n):
        if mn in ('lsl', 'asl'): s.o('asl', 'dp', D(n)); s.o('rol', 'dp', D(n) + 2)
        elif mn == 'lsr': s.o('lsr', 'dp', D(n) + 2); s.o('ror', 'dp', D(n))
        elif mn == 'asr': s.o('lda', 'dp', D(n) + 2); s.o('cmp', 'imm', 0x8000); s.o('ror', 'dp', D(n) + 2); s.o('ror', 'dp', D(n))
        elif mn == 'rol': s.o('asl', 'dp', D(n)); s.o('rol', 'dp', D(n) + 2); L = s.lab(); s.b('bcc', L); s.o('inc', 'dp', D(n)); s.l(L)
        elif mn == 'ror':
            s.o('lda', 'dp', D(n)); s.o('lsr', 'acc'); s.o('ror', 'dp', D(n) + 2); s.o('ror', 'dp', D(n))

    def desl_l(s, mn, q, n):
        s.m16()
        if q == 8 and mn in ('lsl', 'asl', 'asr', 'lsr', 'rol', 'ror') and not s.f & (C | X):
            # desloca um byte inteiro com acessos desalinhados
            a = D(n)
            if mn in ('lsl', 'asl'): s.o('ldy', 'dp', a + 1); s.o('lda', 'dp', a - 1 if False else a); s.o('and', 'imm', 0xFF); s.o('xba'); s.o('sta', 'dp', a); s.o('sty', 'dp', a + 2)
            elif mn in ('rol',): s.o('ldy', 'dp', a + 1); s.o('lda', 'dp', a + 2); s.o('xba'); s.o('and', 'imm', 0xFF); s.o('sta', 'dp', T0); s.o('lda', 'dp', a); s.o('and', 'imm', 0xFF); s.o('xba'); s.o('ora', 'dp', T0); s.o('sta', 'dp', a); s.o('sty', 'dp', a + 2)
            elif mn == 'lsr': s.o('ldy', 'dp', a + 1); s.o('lda', 'dp', a + 2); s.o('xba'); s.o('and', 'imm', 0xFF); s.o('sta', 'dp', a + 2); s.o('sty', 'dp', a)
            elif mn == 'asr': s.o('ldy', 'dp', a + 1); s.o('lda', 'dp', a + 2); s.o('xba'); s.o('and', 'imm', 0xFF); s.o('eor', 'imm', 0x80); s.o('sec'); s.o('sbc', 'imm', 0x80); s.o('sta', 'dp', a + 2); s.o('sty', 'dp', a)
            else: s.nao('ror.l 8')
        else:
            for _ in range(q): s.um_l(mn, n)
        s.ac = None; s.pol = 'n'; s.v0 = True
        if s.f & C and s.f & 3: s.nao('desl.l flags')
        if s.f & 3: s.nz32(('dp', D(n)), ('dp', D(n) + 2))
        if s.f & X: s.guarda_x()
    i_lsl = i_lsr = i_asl = i_asr = i_rol = i_ror = desl

    def muldiv(s, o, rot):
        x, (_, n) = o.ops; f = s.ea(x, 'w'); s.m16(); s.carrega(f, x, 'w') if x[0] == 'd' else s.usa('lda', f); s.o('sta', 'dp', T0); s.o('ldx', 'imm', D(n)); s.c.it.append(('c', rot))
        s.x = s.y = s.ac = None
        if s.f & (C | V): s.f & C and s.nao('mul C')
        if s.f & 3:
            if o.mn[0] == 'm': s.nz32(('dp', D(n)), ('dp', D(n) + 2))
            else: s.o('lda', 'dp', D(n))
        s.logica()
    def i_mulu(s, o): s.muldiv(o, 'rt_mulu')
    def i_muls(s, o): s.muldiv(o, 'rt_muls')
    def i_divu(s, o): s.muldiv(o, 'rt_divu')
    def i_divs(s, o): s.muldiv(o, 'rt_divs')

    def bcd(s, o, soma):
        a, b = o.ops
        if s.f & (C | Z | N) and s.f & (N | Z): s.nao('bcd nz')
        if a[0] == '-': f = s.ea(a, 'b', 0); d = s.ea(b, 'b', 1)
        else: f, d = ('dp', D(a[1])), ('dp', D(b[1]))
        s.m8(); s.o('lda', 'dp', XF); s.o('lsr', 'acc') if soma else (s.o('eor', 'imm', 1), s.o('lsr', 'acc'))
        s.o('sed'); s.usa('lda', d); s.usa('adc' if soma else 'sbc', f); s.o('cld'); s.usa('sta', d)
        if b[0] == 'd': s.mexeu_d(b[1])
        s.pol = 'n' if soma else 'i'; s._p = s.pol; s.o('lda', 'imm', 0); s.o('rol', 'acc'); soma or s.o('eor', 'imm', 1); s.o('sta', 'dp', XF); s.v0 = False
        if s.f & C: s.o('lsr', 'acc'); s.pol = 'n'
    def i_abcd(s, o): s.bcd(o, True)
    def i_sbcd(s, o): s.bcd(o, False)

    def i_addx(s, o, soma=True):
        a, b = o.ops; s.m16()
        if s.f: s.nao('addx flags')
        s.o('lda', 'dp', XF); soma or s.o('eor', 'imm', 1); s.o('lsr', 'acc')
        for k in (0, 2) if o.sz == 'l' else (0,): s.o('lda', 'dp', D(b[1]) + k); s.o('adc' if soma else 'sbc', 'dp', D(a[1]) + k); s.o('sta', 'dp', D(b[1]) + k)
        s.mexeu_d(b[1])
    def i_subx(s, o): s.i_addx(o, False)
    def i_nop(s, o): pass
    def i_stop(s, o): s.c.it.append(('c', 'rt_espera')); s.x = s.y = s.ac = None

    # ------------------------------------------------------------ controle
    def salta(s, t):
        if t in s.ganchos.get('vai', {}): t = s.ganchos['vai'][t]
        s.c.it.append(('j', t)); s.c.it.append(('fim',))

    def indireto(s, x, chama):
        s.m16()
        if x[0] == 'm':
            n = x[1]; s.o('lda', 'dp', A(n)); s.o('ldx', 'dp', A(n) + 2)
        elif x[0] == 'px': s.o('lda', 'dp', D(x[2][1])); s.o('clc'); s.o('adc', 'imm', x[1] & 0xFFFF); s.o('ldx', 'imm', x[1] >> 16)
        else: s.nao('salto')
        s.c.it.append(('c' if chama else 'j', 'rt_salta'))

    def registra(s, t):
        """estado dos indices na aresta para o bloco t"""
        e = (s.x if s.x and s.x[0] == 'A' and s.x[2] == 0 else None, s.y if s.y and s.y[0] == 'A' and s.y[2] == 0 else None)
        s.sai[t] = e if t not in s.sai else tuple(p if p == q else None for p, q in zip(s.sai[t], e))

    def desvio(s, o, L=None):
        """emite o desvio condicional para L usando os flags no P"""
        c = o.mn; L = L or alvo(o); i = s.pol == 'i'; cs, cc = ('bcc', 'bcs') if i else ('bcs', 'bcc')
        if c in ('beq', 'bne', 'bmi', 'bpl'): s.b(c, L)
        elif c == 'bcs': s.b(cs, L)
        elif c == 'bcc': s.b(cc, L)
        elif c == 'bhi': k = s.lab(); s.b('beq', k); s.b(cc, L); s.l(k)
        elif c == 'bls': s.b('beq', L); s.b(cs, L)
        else:
            k = s.lab()
            if c == 'bgt': s.b('beq', k)
            if c == 'ble': s.b('beq', L)
            pos, neg = ('bpl', 'bmi') if c in ('bge', 'bgt') else ('bmi', 'bpl')
            if s.v0: s.b(pos, L)
            else: q = s.lab(); s.b('bvs', q); s.b(pos, L); s.b('bra', k); s.l(q); s.b(neg, L)
            s.l(k)

    def controle(s, a, o):
        """devolve True se tratou"""
        mn = o.mn; nx = a + o.n; lv = VIVA[a]
        if a in GOTO: s.m16(); s.salta(GOTO[a]); return True
        if mn in COND:
            s.m16()
            if lv & C and s.pol == 'i' and any(0 for t in ()): s.pendente = True
            if lv & C and s.pol == 'i':
                # C ainda sera lido depois do desvio: normaliza antes, mantendo os flags do proprio desvio
                s.normaliza_c(); s.m16()
            s.registra(alvo(o)); s.desvio(o); return True
        if mn == 'bra' or mn == 'jmp':
            t = alvo(o)
            if lv & C: s.normaliza_c()
            s.m16()
            if t == IND: s.indireto(o.ops[0], False); s.c.it.append(('fim',)); return True
            s.registra(t)
            if mn == 'bra' or True: s.b('bra', t); s.c.it.append(('fim',))
            return True
        if mn in ('jsr', 'bsr'):
            t = alvo(o); s.m16()
            if t == IND: s.indireto(o.ops[0], True)
            else: s.c.it.append(('c', t))
            s.zera(); return True
        if mn in ('rts', 'rte'):
            if lv & C: s.normaliza_c()
            s.m16(); s.o('rtl'); s.c.it.append(('fim',)); return True
        if mn == 'dbra':
            n = o.ops[0][1]; t = alvo(o); s.m16()
            if lv & (31 - C): s.nao('dbra com flags')
            if lv & C: s.normaliza_c(); s.m16()
            s.ld_d(n); s.o('dec', 'acc'); s.st_d(n); s.registra(t); s.b('bpl', t); return True
        if mn == 'dbeq':
            n = o.ops[0][1]; t = alvo(o); k = s.lab(); s.m16(); s.registra(t)
            if lv & Z == 0: s.nao('dbeq sem Z')
            s.b('beq', k); s.o('lda', 'dp', D(n)); s.o('dec', 'acc'); s.o('sta', 'dp', D(n)); s.o('inc', 'acc'); s.b('beq', k + 'f'); s.o('lda', 'imm', 1); s.b('bra', t); s.l(k + 'f'); s.o('lda', 'imm', 1); s.l(k); s.ac = None; return True
        return False

    def passada(s):
        s.c = Cod(); s.nl = 0; s.faltam = {}; s.sai = {}; s.onde = {}; s.zera(); ORD = sorted(OPS); ant = None
        for a in ORD:
            o = OPS[a]
            if ant is not None and ant + OPS[ant].n != a and s.c.it and s.c.it[-1][0] != 'fim': s.o('stp'); s.c.it.append(('fim',))
            if a in s.lideres:
                if s.c.it and s.c.it[-1][0] != 'fim':
                    if VIVA[ant] & C and OPS[ant].mn not in ('jsr', 'bsr'): s.normaliza_c()
                    s.m16()
                    if OPS[ant].mn not in ('jsr', 'bsr'): s.registra(a)
                    else: s.sai[a] = (None, None)
                v0 = s.v0; s.zera(); s.v0 = False; s.l(a)
                j = s.jx.get(a)
                if j and a not in FUNC and a not in ENTIND: s.x, s.y = j
            s.onde[a] = len(s.c.it)
            ant = a
            g = s.ganchos['em'].get(a)
            if g:
                r = g(s, a)
                if r: continue
            ap = s.ganchos.get('apos', {}).get(a)
            s.live = VIVA[a]; s.e = ENT[a]; fd = flags_def(o); s.f = s.live & fd; s.pin = set(); s.pody = True; s._p = 'n'
            try:
                if s.controle(a, o): continue
                atr = s.live & 31 & ~fd & ~X                              # flags que precisam sobreviver a esta instrucao
                marca = len(s.c.it); est = (s.m, s.x, s.y, s.ac, s.pol, s.v0, s.nl)
                s.emite(o)
                if atr:
                    mud = 0
                    for it in s.c.it[marca:]:
                        if it[0] == 'i': mud |= MUDA.get(it[2], 0)
                        if it[0] == 'c': mud = 15
                    if mud & atr:
                        del s.c.it[marca:]; s.m, s.x, s.y, s.ac, s.pol, s.v0, s.nl = est; pp = s.pol; vv = s.v0; s.pin = set()
                        s.m8(); s.o('php'); s.o('pla'); s.o('sta', 'dp', FS); s.emite(o); s.m8(); s.o('lda', 'dp', FS); s.o('pha'); s.o('plp'); s.ac = None; s.pol = pp; s.v0 = vv
                if ap: ap(s, a)
            except (Nao, KeyError, AttributeError, IndexError, TypeError, ValueError) as e:
                if not isinstance(e, Nao): e = repr(e)
                s.faltam[a] = f'{o.mn}.{o.sz} {o.ops} {e}'; s.o('stp'); s.zera()
        s.c.it.append(('fim',))

    def emite(s, o):
        n0 = len(s.c.it); getattr(s, 'i_' + o.mn)(o)

    def traduz(s):
        for v in range(8):
            s.passada(); novo = {a: e for a, e in s.sai.items() if e != (None, None)}
            if v == 0: s.jx = novo; continue
            ruim = {a for a, e in s.jx.items() if any(p and p != q for p, q in zip(e, s.sai.get(a, (None, None))))}
            if not ruim: break
            for a in ruim:
                e = tuple(p if p == q else None for p, q in zip(s.jx[a], s.sai.get(a, (None, None))))
                if e == (None, None): del s.jx[a]
                else: s.jx[a] = e
        return v

