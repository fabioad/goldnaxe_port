#!/usr/bin/env python3
"""Escreve o codigo 65816 traduzido com a instrucao 68000 de origem ao lado.  Uso: listagem.py <saida.asm>"""
import os, sys, warnings
warnings.filterwarnings('ignore'); AQUI = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, AQUI)
import tradutor, ganchos as G, analise

MODO = {}                                                                # opcode -> formato do operando
for base in (0x01, 0x21, 0x41, 0x61, 0x81, 0xA1, 0xC1, 0xE1):
    for d, f in ((0x00, '(${},x)'), (0x02, '${},s'), (0x04, '${}'), (0x06, '[${}]'), (0x08, '#${}'), (0x0C, '${}'), (0x0E, '${}'), (0x10, '(${}),y'), (0x11, '(${})'), (0x12, '(${},s),y'), (0x14, '${},x'), (0x16, '[${}],y'), (0x18, '${},y'), (0x1C, '${},x'), (0x1E, '${},x')): MODO[base + d] = f
for o in (0xA0, 0xA2, 0xC0, 0xE0, 0xC2, 0xE2): MODO[o] = '#${}'
for o in (0x34, 0x3C, 0x74, 0x9E, 0x94, 0xB4, 0xBC, 0x16, 0x1E, 0x36, 0x3E, 0x56, 0x5E, 0x76, 0x7E, 0xD6, 0xDE, 0xF6, 0xFE): MODO[o] = '${},x'
for o in (0x96, 0xB6, 0xBE): MODO[o] = '${},y'
MODO[0x7C] = MODO[0xFC] = '(${},x)'; MODO[0x89] = '#${}'


def op68(o):
    def f(x):
        if not isinstance(x, tuple): return str(x)
        t = x[0]
        if t == 'lista': return '/'.join(f'{r}{n}' for r, n in x[1])
        if t in 'da' and len(x) == 2: return f'{t}{x[1]}'
        if t == '#': return f'#${x[1] & 0xFFFFFFFF:x}'
        if t == '+': return f'(a{x[1]})+'
        if t == '-': return f'-(a{x[1]})'
        if t == 'm': return f'{x[2]}(a{x[1]})' if x[2] else f'(a{x[1]})'
        if t == 'x': return f'{x[2]}(a{x[1]},{x[3][0]}{x[3][1]}.{x[4]})'
        if t == 'abs': return f'${x[1] & 0xFFFFFF:x}'
        if t == 'px': return f'${x[1]:x}(pc,{x[2][0]}{x[2][1]}.{x[3]})'
        return str(x[0]) if len(x) == 1 else str(x)
    return f'{o.mn}{"." + o.sz if o.sz else ""} ' + ','.join(f(x) for x in o.ops)


def main(saida):
    t = tradutor.Trad(G.GANCHOS); t.traduz(); onde = {}
    for a, i in t.onde.items(): onde.setdefault(i, []).append(a)
    nome = lambda r: f'L_{r:05X}' if isinstance(r, int) else str(r)
    with open(saida, 'w') as f:
        f.write('; Golden Axe: programa do 68000 traduzido para o 65816 do SA-1 (gerado por ferramentas/listagem.py)\n; D0-D7 = $00-$1F, A0-A7 = $20-$3F da pagina direta; "rt_" = rotinas de fonte/sa1.asm\n')
        for i, it in enumerate(t.c.it):
            for a in onde.get(i, []): f.write(f'\n; {a:05X}  {op68(analise.OPS[a])}\n')
            k = it[0]
            if k == 'l': f.write(f'{nome(it[1])}:\n')
            elif k == 'i':
                b = it[1]; arg = b[1:][::-1].hex().upper(); f.write(f'        {it[2]:4}{" " + MODO.get(b[0], "${}").format(arg) if arg else ""}\n'.replace(' \n', '\n'))
            elif k == 'b': f.write(f'        {it[1]:4} {nome(it[2])}\n')
            elif k in 'jc': f.write(f'        {"jml" if k == "j" else "jsl":4} {nome(it[1])}\n')
            else: f.write(f'        ; {k} {" ".join(nome(x) for x in it[1:])}\n')
        print(saida, len(t.onde), 'instrucoes do 68000')


if __name__ == '__main__': main(sys.argv[1])
