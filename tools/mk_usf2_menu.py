#!/usr/bin/env python3
"""(USF2 b, owner: "The Super Turbo logo is still on the main menu") the mode menu's logo -> usf2's ULTRA STREET
FIGHTER II / The Final Challengers logo (the TITLE helper's port-fit title picture big/title/assets/ti_title.png,
rows 0..196, scaled to the old logo's height 136 at the same place: y 16, centred). Rows 0..18 of the PS1 mode-menu
switch block (MODE_SWITCH_OFFSET: tiles + 5 maps + palettes; palettes 0-6 = the logo, 7 = the menu words) are
re-encoded with 7 new palettes; rows 19..27 (the five menu pages) are kept tile for tile.
Out: big/assets-usf2/extra/menu_switch.bin. usage: python3 -I mk_usf2_menu.py"""
import sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, str(Path(__file__).resolve().parent))
from snesgfx import dec_tiles, enc_tiles, dec_pal, enc_pal, render
from mk_usf2_select import kmeans, snap
B = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front'); OFF, TB = 284699648, 22784
with open(B / 'media/ssf2t_snes_port.msu', 'rb') as f:
    f.seek(OFF); tiles = dec_tiles(f.read(TB)); maps = [np.frombuffer(f.read(2048), '<u2').copy() for _ in range(5)]
    pal = dec_pal(f.read(256)).astype(np.int32)
src = Image.open(B / 'title/assets/ti_title.png').convert('RGB').crop((0, 0, 256, 197))
h = 136; w = round(256 * h / 197)
logo = np.array(src.resize((w, h), Image.Resampling.LANCZOS)).astype(np.float32)
img = np.zeros((152, 256, 3), np.float32)
x0 = (256 - w) // 2
img[16:16 + h, x0:x0 + w] = logo
T = []
for ty in range(19):
    for tx in range(32):
        T.append(img[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8].reshape(64, 3))
T = np.array(T)
nonblank = T.sum((1, 2)) > 0
Tn = T[nonblank]
NP = 7
feat = np.concatenate([Tn.mean(1), Tn.std(1) * .5], 1)
g = kmeans(feat, NP).astype(np.float32)
grp = ((feat[:, None] - g[None]) ** 2).sum(-1).argmin(1)
P = np.zeros((NP, 15, 3), np.float32)
for it in range(4):
    for p in range(NP):
        px = Tn[grp == p].reshape(-1, 3) if (grp == p).any() else Tn.reshape(-1, 3)
        P[p] = snap(kmeans(px, 15, iters=10, seed=p + it))
    err = np.stack([((Tn[:, :, None] - P[p][None, None]) ** 2).sum(-1).min(-1).sum(-1) for p in range(NP)], 1)
    grp = err.argmin(1)
newpal = pal.copy()
for p in range(NP):
    newpal[p * 16] = 0
    newpal[p * 16 + 1:p * 16 + 16] = P[p]
out, ids = [], {}
def tid(t):
    k = t.tobytes()
    if k not in ids:
        ids[k] = len(out); out.append(t)
    return ids[k]
tid(np.zeros((8, 8), np.uint8))
newmaps = [m.copy() for m in maps]
k = 0
for ty in range(19):
    for tx in range(32):
        t = T[ty * 32 + tx]
        if t.sum() == 0:
            w_ = 0
        else:
            d = ((t[:, None] - P[grp[k]][None]) ** 2).sum(-1)
            # colour 0 transparent = black backdrop: near-black pixels keep index 0
            idx = (d.argmin(1) + 1).astype(np.uint8)
            idx[t.sum(1) < 24] = 0
            w_ = (grp[k] << 10) | tid(idx.reshape(8, 8))
            k += 1
        for m in newmaps:
            m[ty * 32 + tx] = w_
for m in newmaps:
    for i in range(19 * 32, 1024):
        if (i // 32) >= 19:
            w0 = int(m[i])
            m[i] = (w0 & 0xFC00) | tid(tiles[w0 & 0x3FF]) if (w0 & 0x3FF) else w0 & 0xFC00
assert len(out) <= 1024, len(out)
blob = enc_tiles(np.array(out))
data = blob + b''.join(m.astype('<u2').tobytes() for m in newmaps) + enc_pal(newpal)
(B / 'assets-usf2/extra').mkdir(parents=True, exist_ok=True)
(B / 'assets-usf2/extra/menu_switch.bin').write_bytes(data)
Image.fromarray(render(np.array(out), newmaps[0], dec_pal(enc_pal(newpal)))[:224, :, :3]).save(B / 'runs/menu_new.png')
print('menu tiles', len(out), 'tile bytes', len(blob), 'total', len(data))
