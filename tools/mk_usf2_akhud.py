#!/usr/bin/env python3
"""(USF2 d) Akuma's fight-HUD portrait = usf2's face (the PS1 / port shows a dark silhouette): usf2 harness capture,
objects only (runs/u2/c_ak_hud_obj f03600: P1 Akuma, the portrait at x 0..31, y 32..63), in the record format of
FIGHTERS' tools/usf2_hud.py (mk_fx.hud_portrait_fit, rows[0] + rows[1] + 16 palette words; P1 art mirrored = facing
left like the other records). Out: <tree>/data/usf2_uhudport16.bin. usage: python3 -I mk_usf2_akhud.py <tree>"""
import struct, sys
import numpy as np
from PIL import Image
tree = sys.argv[1]
sys.path.insert(0, f'{tree}/src/snesport')
import mk_fx as FX
a = np.array(Image.open('@@ROOT@@/inputs/mnt/data/sfc-usf2-front/runs/u2/c_ak_hud_obj/f03600.png').convert('RGB')).astype(int)
rgb = a[32:64, 0:32][:, ::-1]
cols = sorted(set(map(tuple, rgb.reshape(-1, 3).tolist())))
assert len(cols) <= 15, len(cols)
idx = np.zeros((32, 32), np.uint8); pal = [0] * 16
for k, c in enumerate(cols):
    idx[(rgb == c).all(-1)] = k + 1
    pal[k + 1] = (c[0] >> 3) | ((c[1] >> 3) << 5) | ((c[2] >> 3) << 10)
fit = FX.hud_portrait_fit(idx, pal)
rows = [b'', b'']
for sp in range(4):
    sy, sx = 16 * (sp >> 1), 16 * (sp & 1)
    for half in range(2):
        for q in range(2):
            rows[half] += FX.enc4(fit[sy + 8 * half:sy + 8 * half + 8, sx + 8 * q:sx + 8 * q + 8])
rec = rows[0] + rows[1] + struct.pack('<16H', *pal)
assert len(rec) == 544
open(f'{tree}/data/usf2_uhudport16.bin', 'wb').write(rec)
print('colours', len(cols), 'record', len(rec))
