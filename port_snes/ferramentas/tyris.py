"""BRAZILIAN SKIN (menu OPTIONS): os 32 quadros retocados da Tyris (parada, andar para cima, ataque, arremesso, pulo, ataque para tras e montada).

Os quadros retocados entram como quadros novos, no fim da tabela; os do fliperama ficam onde estavam. Quem escolhe e'
ganchos.anota, ao por o numero do quadro na lista de sprites: PELE = 0 (como a RAM comeca) usa os retocados.

tyris.py PASTA   refaz dados/tyris.npz a partir dos PNG de PASTA (rom_snes_tyris; os da Tyris montada vem de PASTA/../out/sprites; pede Pillow)"""
import os, sys
import numpy as np
DADOS = os.path.dirname(os.path.abspath(__file__)) + '/../dados/tyris.npz'
PELE = 0xFD00                                                            # palavra na RAM do 68000 ($FFFD00, a pilha do original, que aqui nao existe): 0 = ligado
NOVO = 1177 + 61                                                         # numero do primeiro retocado: depois dos quadros do fliperama e dos do titulo
# (PNG, numero do primeiro, quadro do fliperama, quantos). Os outros PNG da pasta sao iguais aos do fliperama ou nao servem para a troca
PNG = (('subir_costas', 0, 305, 6), ('parada', 0, 311, 1), ('ataque', 0, 312, 8), ('agarrao', 3, 322, 4), ('pulo', 0, 337, 4), ('golpe_rotatorio', 0, 348, 7))
# montada nas bestas: (PNG, quadro do fliperama). O 388 (b09_aed9e_h048_c02_2f7aa1.png) e' igual ao do fliperama: nao precisa de troca
MONTADA = (('b09_aef25_h046_c02_924d47', 389), ('b09_af061_h046_c02_6ccced', 390))
QUADROS = [q + i for _, _, q, n in PNG for i in range(n)] + [q for _, q in MONTADA]
COR = {0xFFFFFF: 1, 0xC60000: 2, 0xA50000: 3, 0xFFE7C6: 4, 0xF7C6A5: 5, 0xD6A584: 6, 0xC69473: 7, 0xB58463: 8, 0x9C6B4A: 9, 0x7B4A29: 10, 0x524221: 11, 0xADB5BD: 12, 0x738494: 13, 0x730000: 14}      # -> pens da paleta da Tyris


def faixas():
    """trechos seguidos de QUADROS: (primeiro, ultimo + 1, numero novo do primeiro)"""
    r = []
    for i, q in enumerate(QUADROS):
        if r and r[-1][1] == q: r[-1][1] += 1
        else: r.append([q, q + 1, NOVO + i])
    return r


def quadros(R):
    """os quadros retocados, na ordem de QUADROS e do tamanho dos originais"""
    d = np.load(DADOS); r = [d[f'q{q}'] for q in QUADROS]
    for q, e in zip(QUADROS, r): assert e.shape == R.quadro(q).shape, q
    return r


def importa(pasta):
    from PIL import Image
    sys.path.insert(0, os.path.dirname(DADOS) + '/../../tools'); from ga_dados import Rom; R = Rom(); d = {}
    L = [(f'{nome}/{nome}_{k + i:02d}.png', q + i) for nome, k, q, n in PNG for i in range(n)] + [(f'../out/sprites/{nome}.png', q) for nome, q in MONTADA]
    for arq, q in L:
        o = R.quadro(q); e = np.zeros_like(o); ys, xs = np.nonzero(o); y0, x0 = ys.min(), xs.min()
        p = np.array(Image.open(f'{pasta}/{arq}').convert('RGBA')).astype(int)
        assert p.shape[:2] == (ys.max() + 1 - y0, xs.max() + 1 - x0), arq                                        # o PNG e' o quadro sem as margens vazias
        for y, x in zip(*np.nonzero(p[..., 3])): e[y0 + y, x0 + x] = COR[p[y, x, 0] << 16 | p[y, x, 1] << 8 | p[y, x, 2]]
        assert (e != o).any(), arq; d[f'q{q}'] = e
    np.savez_compressed(DADOS, **d); print(len(d), 'quadros,', os.path.getsize(DADOS), 'bytes')


if __name__ == '__main__': importa(sys.argv[1])
