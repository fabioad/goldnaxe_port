#!/usr/bin/env python3
"""USF2 VS screen (FRONT agent): (1) the "ULTRA" wallpaper record in place of the PS1 "SUPER" one (front record
FRONT_VS_BASE + pair, 193081900): usf2's scroll3 (PC_LAYERMASK=8) at full brightness, one 128-line period (usf2 and
the port both scroll it vertically with a 128-line wrap), NEAREST-fit 384 -> 256, repeated to the 32x32 map;
palette 0 = its 7 colours, palettes 1-7 kept from the PS1 record. (2) VS portrait packets for Akuma (16), Evil Ryu
(17), Violent Ken (18): usf2 scroll2 (portrait) + objects (name), fit 384 -> 256, as the PS1 VS packets (P1 left,
P2 right, name row y 176). Out: big/assets-usf2/vs/."""
import sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/tools')
sys.path.insert(0, str(Path(__file__).resolve().parent))
from snesgfx import enc_tiles, enc_pal, dec_pal, render
BIG = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front')
OUT = BIG / 'assets-usf2/vs'
U2 = BIG / 'runs/u2'
MSU = BIG / 'media/ssf2t_snes_port.msu'
PS1_VS = (193081900, 10080)


def wallpaper():
    a = np.array(Image.open(U2 / 'vs8/f03151.png').convert('RGB'))
    per = a[0:128]
    fit = np.array(Image.fromarray(per).resize((256, 128), Image.Resampling.NEAREST))
    full = np.concatenate([fit, fit], 0)                     # 256 x 256
    cols = sorted(set(map(tuple, full.reshape(-1, 3).tolist())))
    assert len(cols) <= 15, len(cols)
    lut = {c: i + 1 for i, c in enumerate(cols)}
    idx = np.vectorize(lambda r, g, b: lut[(r, g, b)])(full[:, :, 0], full[:, :, 1], full[:, :, 2]).astype(np.uint8)
    tiles, ids, mapw = [], {}, np.zeros(1024, np.uint16)
    for ty in range(32):
        for tx in range(32):
            t = idx[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            k = t.tobytes()
            if k not in ids:
                ids[k] = len(tiles)
                tiles.append(t)
            mapw[ty * 32 + tx] = ids[k]
    assert len(tiles) <= 512, len(tiles)
    with open(MSU, 'rb') as f:
        f.seek(PS1_VS[0] + PS1_VS[1] + 2048)
        old = bytearray(f.read(256))
    pal = np.zeros((16, 3), np.int32)
    for c, i in lut.items():
        pal[i] = c
    old[0:32] = enc_pal(pal)
    rec = enc_tiles(np.array(tiles)) + mapw.astype('<u2').tobytes() + bytes(old)
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'vs_ultra.bin').write_bytes(rec)
    Image.fromarray(render(np.array(tiles), mapw, dec_pal(bytes(old)))[:224, :, :3]).save(OUT / 'vs_ultra.png')
    print('vs wallpaper tiles', len(tiles), 'bytes', len(rec))


def vs_packet(tag, side):
    import mk_select_native as MSN
    s2 = np.array(Image.open(sorted((U2 / (tag + '_4')).glob('f*.png'))[0]).convert('RGB'))
    ob = np.array(Image.open(sorted((U2 / (tag + '_1')).glob('f*.png'))[0]).convert('RGB'))
    a = np.zeros((224, 384, 4), np.uint8)
    x0, x1 = (0, 192) if side == 0 else (192, 384)
    m = s2[:, x0:x1].sum(2) > 0                       # the portrait (scroll2 of this half)
    a[:, x0:x1, :3][m] = s2[:, x0:x1][m]
    a[:, x0:x1, 3][m] = 255
    nx0, nx1 = (0, 158) if side == 0 else (236, 384)  # the name (objects, rows 177..194), clear of the VS emblem
    nm = ob[177:196, nx0:nx1]
    mm = (nm.sum(2) > 0) & ~((nm[:, :, 0] > 200) & (nm[:, :, 1] < 60) & (nm[:, :, 2] < 60)) \
        & ~((nm[:, :, 2] > 200) & (nm[:, :, 0] < 60))
    a[177:196, nx0:nx1, :3][mm] = nm[mm]
    a[177:196, nx0:nx1, 3][mm] = 255
    fit = np.array(Image.fromarray(a).resize((256, 224), Image.Resampling.NEAREST))
    data, recon, n = MSN.packet(fit, side)
    return data, recon


if __name__ == '__main__':
    wallpaper()
    if len(sys.argv) > 1:
        for tag, f in (('vser', 17), ('vsvk', 18), ('vsak', 16)):
            for side in range(2):
                p = U2 / f'{tag}{side}_4'
                if not p.exists():
                    continue
                data, recon = vs_packet(f'{tag}{side}', side)
                (OUT / f'vsp_{side}_{f}.bin').write_bytes(data)
                Image.fromarray(recon).save(OUT / f'vsp_{side}_{f}.png')
                print('vs packet', side, f)
