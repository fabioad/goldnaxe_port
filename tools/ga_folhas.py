#!/usr/bin/env python3
"""Monta uma folha por modulo com todas as tiras de animacao, rotuladas com endereco e rotinas que as usam.
uso: python3 tools/ga_folhas.py SAIDA"""
import csv, glob, os, sys
from PIL import Image, ImageDraw
LARG, ALT, N = 1900, 2600, 0
for c in sorted(glob.glob(f'{sys.argv[1]}/**/codigo/*_scripts_por_estado.csv', recursive=True)):
    mod = os.path.basename(c)[:-len('_scripts_por_estado.csv')]; an = os.path.join(os.path.dirname(os.path.dirname(c)), 'animacoes', mod)
    if not os.path.isdir(an): continue
    for v in glob.glob(f'{an}/folha_*.png'): os.remove(v)
    pag = []; W = None
    for r in csv.DictReader(open(c)):
        n = 'script_' + r['script'][7:].upper(); f = f'{an}/{n}.png'
        if os.path.exists(f): im = Image.open(f).convert('RGBA')
        elif os.path.exists(f'{an}/{n}.gif'): im = Image.open(f'{an}/{n}.gif').convert('RGBA'); im = im.resize((max(1, im.width // 2), max(1, im.height // 2)))
        else: continue
        if im.width > LARG: im = im.resize((LARG, im.height * LARG // im.width))
        t = r['rotulos_que_o_usam'].split(); t = next((x for x in t if not x.startswith(('loc_', 'sub_', '('))), r['estado_ativado_junto'] and 'estado ' + r['estado_ativado_junto'])
        t = f'{n[7:]} {t}'[:46]; la = max(im.width, 6 * len(t)) + 10
        if W is None: W = Image.new('RGB', (LARG, ALT), (60, 60, 80)); d = ImageDraw.Draw(W); x = y = hh = 0
        if x + la > LARG: x = 0; y += hh + 18; hh = 0
        if y + im.height + 14 > ALT: pag.append(W.crop((0, 0, LARG, y or ALT))); W = Image.new('RGB', (LARG, ALT), (60, 60, 80)); d = ImageDraw.Draw(W); x = y = hh = 0
        d.text((x + 2, y), t, fill=(255, 255, 0)); W.paste(im, (x, y + 13), im); x += la; hh = max(hh, im.height)
    if W: pag.append(W.crop((0, 0, LARG, min(ALT, y + hh + 16))))
    for i, p in enumerate(pag): p.save(f'{an}/folha_{i + 1}.png', optimize=True); N += 1
print(N, 'folhas')
