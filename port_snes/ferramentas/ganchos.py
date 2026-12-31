"""Pontos em que a traducao direta e' trocada por codigo proprio (hardware da placa e espera de quadro)."""
from analise import *
import menu, sega, tyris


def chama(s, r): s.m16(); s.c.it.append(('c', r)); s.x = s.y = s.ac = None


def apos(r): return lambda s, a: chama(s, r)


def espera(s, a):
    """$3C9C: tst.b $ec1c / beq -> entrega o quadro em vez de girar"""
    s.m8(); s.o('lda', 'abs', 0xEC1C ^ 1); s.b('bne', 0x3CA2 if False else '.espera'); chama(s, 'rt_quadro'); s.b('bra', 0x3C9C); s.l('.espera'); s.m = 8; s.m16(); s.ac = None
    return True


def nada(s, a): return True


def solto(s, a): s.larg('b'); s.o('lda', 'imm', 0xFF); s.o('sta', 'dp', 4 * OPS[a].ops[1][1]); s.ac = None; return True



def tira_volta(s, a):
    """$7B3A: tira o endereco de retorno da pilha (3 bytes no 65816) e guarda em $64-$66"""
    s.m16(); s.o('pla'); s.o('sta', 'dp', 0x64); s.m8(); s.o('pla'); s.o('sta', 'dp', 0x66); s.m16(); s.ac = None; return True


def poe_volta(s, a): s.m8(); s.o('lda', 'dp', 0x66); s.o('pha'); s.m16(); s.o('lda', 'dp', 0x64); s.o('pha'); s.ac = None; return True


def so24(s, a):
    """$71EE: o ponteiro do texto vem com marca no byte alto, que o barramento de 24 bits do 68000 ignora"""
    s.m16(); s.o('lda', 'dp', 0x22); s.o('and', 'imm', 0xFF); s.o('sta', 'dp', 0x22); s.x = s.ac = None


def anota(s, a):
    """$43FC/$458A: guarda o numero do quadro (6(a6)) na palavra 6 da entrada de sprite, que o original deixa sem uso.
    Com BRAZILIAN SKIN ligado, os quadros da Tyris que tem versao retocada (tyris.py) trocam de numero aqui"""
    f = s.lab(); s.m16(); s.o('ldy', 'dp', 0x38); s.o('lda', 'absy', 6); F = tyris.faixas()
    s.o('cmp', 'imm', F[0][0]); s.b('bcc', f); s.o('cmp', 'imm', F[-1][1]); s.b('bcs', f); s.o('ldx', 'abs', tyris.PELE); s.b('bne', f)
    for a, b, n in F:
        p = s.lab(); s.o('cmp', 'imm', a); s.b('bcc', f); s.o('cmp', 'imm', b); s.b('bcs', p); s.o('clc'); s.o('adc', 'imm', n - a); s.b('bra', f); s.l(p)
    s.l(f)
    s.o('ldx', 'dp', 0x20); s.o('sta', 'absx', 2); s.x = s.y = s.ac = None


def entrada(s, a):
    """$3022/$3072: lea (a1,d0.w),a3 e quatro copias -> a entrada de sprite inteira (e a palavra 6) de uma vez"""
    s.m16(); s.o('lda', 'dp', 0x24); s.o('clc'); s.o('adc', 'dp', 0); s.o('tax'); s.o('ldy', 'dp', 0x28)
    for k in range(0, 14, 2): s.o('lda', 'absx', k); s.o('sta', 'absy', k)
    s.o('tya'); s.o('clc'); s.o('adc', 'imm', 16); s.o('sta', 'dp', 0x28); s.o('txa'); s.o('clc'); s.o('adc', 'imm', 12); s.o('sta', 'dp', 0x2C); s.o('lda', 'imm', 0xFFFF); s.o('sta', 'dp', 0x2E); s.x = s.y = s.ac = None; return True


def lista(s, a):
    """$306A: percorre 64 indices (byte negativo = vazio) e copia as entradas ocupadas; dois indices por leitura"""
    def copia():
        s.o('and', 'imm', 0x7F)
        for _ in range(4): s.o('asl', 'acc')
        s.o('clc'); s.o('adc', 'dp', 0x24); s.o('tax'); s.o('ldy', 'dp', 0x28)
        for k in range(0, 14, 2): s.o('lda', 'absx', k); s.o('sta', 'absy', k)
        s.o('tya'); s.o('clc'); s.o('adc', 'imm', 16); s.o('sta', 'dp', 0x28)
        s.o('txa'); s.o('clc'); s.o('adc', 'imm', 12); s.o('sta', 'dp', 0x2C); s.o('lda', 'imm', 0xFFFF); s.o('sta', 'dp', 0x2E)
    p, q, r, t = (s.lab() for _ in range(4))
    s.m16(); s.o('ldx', 'dp', 0x20); s.l(p)
    s.o('lda', 'absx', 0); s.o('and', 'imm', 0x8080); s.o('cmp', 'imm', 0x8080); s.b('beq', q)
    s.o('lda', 'absx', 0); s.b('bmi', r); s.o('stx', 'dp', 0x20); s.o('xba'); copia(); s.o('ldx', 'dp', 0x20); s.l(r)
    s.o('lda', 'absx', 0); s.o('bit', 'imm', 0x80); s.b('bne', q); s.o('stx', 'dp', 0x20); copia(); s.o('ldx', 'dp', 0x20); s.l(q)
    s.o('inx'); s.o('inx'); s.o('dec', 'dp', 4); s.o('dec', 'dp', 4); s.b('bpl', p)
    s.o('stx', 'dp', 0x20); s.o('dex'); s.o('dex'); s.o('lda', 'absx', 0); s.o('and', 'imm', 0xFF); s.o('bit', 'imm', 0x80); s.b('bne', t)
    for _ in range(4): s.o('asl', 'acc')
    s.l(t); s.o('sta', 'dp', 0); s.o('stz', 'dp', 2); s.x = s.y = s.ac = None; return True


def pula(s, a):
    """tira um jsr: a tela da SEGA nao usa a janela que abre e fecha"""
    s.m16(); s.x = s.y = s.ac = None; return True


def dura_sega(s, a): s.m16(); s.o('lda', 'imm', sega.quadros() + sega.SOBRA); s.o('sta', 'dp', 0); s.x = s.y = s.ac = None; return True


def volta(s, a): s.m16(); s.o('rtl'); s.c.it.append(('fim',)); return True


def antes(r):
    def g(s, a): chama(s, r)
    return g


# telas refeitas para 256 pontos: cada uma avisa rt_quadro ao ligar o video
TELAS = {0x3706E: 'rt_tl_abre', 0x716: 'rt_tl_titulo', 0x363D8: 'rt_tl_bio', 0x363F0: 'rt_tl_bio', 0x49CE: 'rt_tl_rank', 0x10A4: 'rt_tl_demo', 0x365E6: 'rt_tl_fim', 0x71CA: 'rt_tl_mapa', 0x7238: 'rt_tl_letra', menu.monta()[1]['liga']: 'rt_tl_menu'}
EM = {0x3022: entrada, **{k: nada for k in (0x3026, 0x3028, 0x302A, 0x302C)}, 0x306A: lista, **{k: nada for k in (0x306C, 0x306E, 0x3070, 0x3072, 0x3076, 0x3078, 0x307A, 0x307C, 0x307E)}, 0x7B3A: tira_volta, 0x7B48: poe_volta, 0x3C9C: espera, 0x3CA0: nada, 0x2F94: nada, 0x5B4E: solto, 0x5B52: solto, 0x5B56: solto, 0x37068: pula, 0x3707C: pula, 0x37082: dura_sega, 0x3708C: volta, **{a: antes(r) for a, r in TELAS.items()}}
APOS = {0x73A0: apos('rt_tl_fundo'), 0x73B0: apos('rt_tl_cheio'), 0x5828: apos('rt_tl_sega'), 0x5840: apos('rt_tl_logo'), 0x43FC: anota, 0x458A: anota, 0x71EE: so24, 0xA8D6: apos('rt_mult'), 0xA922: apos('rt_mult'), 0xAB6E: apos('rt_mult'), 0xABC2: apos('rt_cmp2z'), 0xABE0: apos('rt_cmp2'), 0xABFE: apos('rt_cmp2'),
        0xAE38: apos('rt_cmp1z'), 0xAE56: apos('rt_cmp1'), 0xAE74: apos('rt_cmp1')}
GANCHOS = {'em': EM, 'apos': APOS}
MUDOS = {0x306A, 0x3070, 0x307E}                                                            # blocos sem correspondencia com o original (verificador)
