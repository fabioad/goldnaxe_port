"""Montador minimo de 65816 usado pelo tradutor: opcodes, desvios com alcance automatico e varios bancos de 64 KB."""
_g = {'ora': 0x00, 'and': 0x20, 'eor': 0x40, 'adc': 0x60, 'sta': 0x80, 'lda': 0xA0, 'cmp': 0xC0, 'sbc': 0xE0}
_m = {'imm': 0x09, 'dp': 0x05, 'abs': 0x0D, 'absx': 0x1D, 'absy': 0x19, 'long': 0x0F, 'longx': 0x1F, 'ind': 0x07, 'indy': 0x17, 'sr': 0x03, 'dpx': 0x15}
TAM = {'imm': 0, 'dp': 1, 'abs': 2, 'absx': 2, 'absy': 2, 'long': 3, 'longx': 3, 'ind': 1, 'indy': 1, 'sr': 1, 'dpx': 1, 'dpy': 1, 'acc': 0, 'imp': 0, 'rep': 1}
OP = {(o, m): b + k for o, b in _g.items() for m, k in _m.items() if (o, m) != ('sta', 'imm')}
OP.update({('inc', 'dp'): 0xE6, ('inc', 'abs'): 0xEE, ('inc', 'absx'): 0xFE, ('inc', 'acc'): 0x1A, ('dec', 'dp'): 0xC6, ('dec', 'abs'): 0xCE, ('dec', 'absx'): 0xDE, ('dec', 'acc'): 0x3A,
           ('stz', 'dp'): 0x64, ('stz', 'abs'): 0x9C, ('stz', 'absx'): 0x9E, ('bit', 'imm'): 0x89, ('bit', 'dp'): 0x24, ('bit', 'abs'): 0x2C, ('bit', 'absx'): 0x3C,
           ('ldx', 'imm'): 0xA2, ('ldx', 'dp'): 0xA6, ('ldx', 'abs'): 0xAE, ('ldx', 'absy'): 0xBE, ('ldy', 'imm'): 0xA0, ('ldy', 'dp'): 0xA4, ('ldy', 'abs'): 0xAC, ('ldy', 'absx'): 0xBC,
           ('stx', 'dp'): 0x86, ('stx', 'abs'): 0x8E, ('sty', 'dp'): 0x84, ('sty', 'abs'): 0x8C, ('cpx', 'imm'): 0xE0, ('cpx', 'dp'): 0xE4, ('cpy', 'imm'): 0xC0,
           ('rep', 'rep'): 0xC2, ('sep', 'rep'): 0xE2})
for o, b in (('asl', 0x06), ('rol', 0x26), ('lsr', 0x46), ('ror', 0x66)): OP.update({(o, 'dp'): b, (o, 'abs'): b + 8, (o, 'absx'): b + 24, (o, 'acc'): b + 4})
IMP = dict(tax=0xAA, tay=0xA8, txa=0x8A, tya=0x98, txy=0x9B, tyx=0xBB, inx=0xE8, iny=0xC8, dex=0xCA, dey=0x88, clc=0x18, sec=0x38, clv=0xB8, cld=0xD8, sed=0xF8, xba=0xEB, pha=0x48, pla=0x68,
           phx=0xDA, plx=0xFA, phy=0x5A, ply=0x7A, php=0x08, plp=0x28, rtl=0x6B, rts=0x60, txs=0x9A, tsx=0xBA, nop=0xEA, tcd=0x5B, tdc=0x7B, tcs=0x1B, tsc=0x3B, stp=0xDB, wai=0xCB, phb=0x8B, plb=0xAB)
BR = dict(bcc=0x90, bcs=0xB0, beq=0xF0, bne=0xD0, bmi=0x30, bpl=0x10, bvc=0x50, bvs=0x70, bra=0x80)
INV = dict(bcc='bcs', bcs='bcc', beq='bne', bne='beq', bmi='bpl', bpl='bmi', bvc='bvs', bvs='bvc')
MUDA = {}                                                                # flags alteradas por opcode, em bits N1 Z2 V4 C8
for o in ('ora', 'and', 'eor', 'lda', 'inc', 'dec', 'ldx', 'ldy', 'tax', 'tay', 'txa', 'tya', 'txy', 'tyx', 'inx', 'iny', 'dex', 'dey', 'xba', 'pla', 'plx', 'ply', 'tdc', 'tsc', 'tsx'): MUDA[o] = 3
for o in ('adc', 'sbc', 'plp'): MUDA[o] = 15
for o in ('cmp', 'cpx', 'cpy', 'asl', 'lsr', 'rol', 'ror'): MUDA[o] = 11
MUDA.update(bit=7, clc=8, sec=8, clv=4)


class Cod:
    """lista de itens: ('i', bytes) | ('b', cond, rotulo) | ('j'|'c', rotulo) | ('l', rotulo) | ('w3', rotulo) | ('fim',)"""
    def __init__(s): s.it = []

    def o(s, op, modo=None, v=0, m8=False):
        if modo is None: s.it.append(('i', bytes([IMP[op]]), op)); return
        b = OP[op, modo]
        n = TAM[modo]
        if modo == 'imm': n = 1 if m8 and op not in ('ldx', 'ldy', 'cpx', 'cpy') else 2
        s.it.append(('i', bytes([b]) + (v & (1 << 8 * n) - 1).to_bytes(n, 'little'), op))

    def b(s, c, l): s.it.append(('b', c, l))


def monta(itens, bancos, base_ext):
    """itens -> {banco: bytes}, rotulos.  Um item ('fim',) marca ponto onde a execucao nao continua (pode trocar de banco)."""
    longos = set(); rot = {}; bloco = []; ini = 0
    segs = []
    for k, x in enumerate(itens):
        if x[0] == 'fim': segs.append((ini, k + 1)); ini = k + 1
    if ini < len(itens): segs.append((ini, len(itens)))

    def tam(k):
        x = itens[k]; t = x[0]
        if t == 'i': return len(x[1])
        if t in 'jc': return 4
        if t == 'b': return (4 if x[1] == 'bra' else 6) if k in longos else 2
        return 0
    seg_banco = None
    for volta in range(40):
        # distribui segmentos pelos bancos (fixado na primeira volta com folga para os desvios que crescerem)
        if seg_banco is None or volta < 6:
            seg_banco = []; b = 0; p = 0
            for i, f in segs:
                n = sum(tam(k) for k in range(i, f))
                if p + n > 0xFE00: b += 1; p = 0
                seg_banco.append(b); p += n
        pos = {}; rot = {}; p = 0; ant = None
        for (i, f), b in zip(segs, seg_banco):
            if b != ant: p = 0; ant = b
            for k in range(i, f):
                pos[k] = (b, p)
                if itens[k][0] == 'l': rot[itens[k][1]] = (b, p)
                p += tam(k)
                if p > 0x10000: raise SystemExit(f'banco {b} estourou')
        novo = 0
        for k, x in enumerate(itens):
            if x[0] == 'b' and k not in longos:
                b, p = pos[k]; r = rot.get(x[2])
                if r is None or r[0] != b or not -128 <= r[1] - p - 2 <= 127: longos.add(k); novo += 1
        if not novo and volta >= 6: break
    if max(seg_banco) >= len(bancos): raise SystemExit(f'faltam bancos: {max(seg_banco) + 1}')
    out = {bancos[b]: bytearray() for b in sorted(set(seg_banco))}

    def ender(l):
        if l in rot: b, p = rot[l]; return bancos[b] << 16 | p
        return base_ext(l)
    for (i, f), sb in zip(segs, seg_banco):
        o = out[bancos[sb]]
        for k in range(i, f):
            x = itens[k]; t = x[0]
            if t == 'i': o += x[1]
            elif t in 'jc':
                e = ender(x[1]); o += bytes([0x5C if t == 'j' else 0x22]) + e.to_bytes(3, 'little')
            elif t == 'b':
                if k in longos:
                    e = ender(x[2])
                    if x[1] != 'bra': o += bytes([BR[INV[x[1]]], 4])
                    o += b'\x5c' + e.to_bytes(3, 'little')
                else: o += bytes([BR[x[1]], (rot[x[2]][1] - pos[k][1] - 2) & 255])
    return out, {l: bancos[b] << 16 | p for l, (b, p) in rot.items()}
