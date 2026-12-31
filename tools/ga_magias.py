#!/usr/bin/env python3
"""Transforma as fotos do modo "magia" de ga_captura.lua em GIFs e em uma folha por personagem.
uso: python3 tools/ga_magias.py CAPTURAS SAIDA   (CAPTURAS/magia0, magia1 e magia2)"""
import glob, os, re, sys
from PIL import Image, ImageDraw
for c, quem in enumerate(('ax_battler', 'tyris_flare', 'gilius_thunderhead')):
    d = f'{sys.argv[2]}/02_personagens/{quem}/magia_em_execucao'; os.makedirs(d, exist_ok=True); linhas = []
    F = sorted(glob.glob(f'{sys.argv[1]}/magia{c}/magia_*.png')); N = sorted({int(re.search(r'magia_(\d+)_', f)[1]) for f in F})
    for n in N:
        ims = [Image.open(f).convert('RGB') for f in F if f'/magia_{n}_' in f]
        pal = [i.quantize(255, dither=Image.Dither.NONE) for i in ims]
        pal[0].save(f'{d}/nivel_{n}.gif', save_all=True, append_images=pal[1:], duration=50, loop=0)
        linhas.append((n, [ims[int((k + .5) * (len(ims) - 13) / 6)] for k in range(6)]))
    w, h = linhas[0][1][0].size; W = Image.new('RGB', (6 * w, len(linhas) * h))
    for y, (n, q) in enumerate(linhas):
        for x, i in enumerate(q): W.paste(i, (x * w, y * h))
        ImageDraw.Draw(W).text((4, y * h + h // 2 - 40), f'nivel {n}', fill=(255, 255, 0))
    W.save(f'{d}/folha.png', optimize=True); print(quem, N)
