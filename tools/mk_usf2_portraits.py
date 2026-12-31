#!/usr/bin/env python3
"""USF2 select portrait packets (FRONT agent, 2026-12-06).

Arcade select panels (portrait + name + flag, mk_select_native.py packet format), two sides x 22 ids:
  0..15 stock: the port's packets (PortraitOffsets 0..15 / 20..35) with the PS1 "1P"/"2P" label pixels erased (the
        labels are BG2 now, beside the 10x2 grid) and the flag cells moved next to the portrait as usf2 (P1 right of
        its portrait, P2 left of its portrait), because the 10x2 grid now spans the old flag corners;
  16    Akuma: usf2's portrait (the port's arcade panel is the PS1 hidden silhouette);
  17..19 the speed panels, unchanged;
  20 / 21 Evil Ryu / Violent Ken: from usf2 captures (scroll2 = portrait, objects = name + flag), portrait NEAREST-fit
        from 96 x 110 CPS2 px to the PS1 panel's 80 x 112, name / flag fit x 2/3.
Output: big/assets-usf2/portraits/panel_<side>_<id>.bin (8578 B each) + previews.
"""
import sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/tools')
sys.path.insert(0, str(Path(__file__).resolve().parent))
import mk_select_native as MSN
from packet import parse, render, SIZE

BIG = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front')
OUT = BIG / 'assets-usf2/portraits'
MSU = BIG / 'media/ssf2t_snes_port.msu'
PORT0 = 9643520
U2 = BIG / 'runs/u2'
FLAG_TOP = 72
FLAG_LEFT_P1 = 86
FLAG_RIGHT_P2 = 169


def old_packet(entry):
    with open(MSU, 'rb') as f:
        f.seek(PORT0 + SIZE * entry)
        return bytearray(f.read(SIZE))


def cell_pixels(tiles, t, big):
    n = 2 if big else 1
    out = np.zeros((8 * n, 8 * n), np.uint8)
    for dy in range(n):
        for dx in range(n):
            out[dy * 8:dy * 8 + 8, dx * 8:dx * 8 + 8] = tiles[(t + dy * 16 + dx) & 255]
    return out


def edit_stock(b, side):
    """erase the PS1 side label (y 136..149 band, the label's x range) and move the flag cells (top >= 144)."""
    tiles, pals, descs = parse(bytes(b))
    from snesgfx import enc_tiles
    tiles = tiles.copy()
    lx0, lx1 = (8, 40) if side == 0 else (208, 256)
    # flag pixel bbox (cells with top >= 144) after erasing the label
    fx = []
    fy = []
    for i, (x, y, t, a) in enumerate(descs):
        big = bool(a & 0x10)
        n = 2 if big else 1
        top = y + 1
        for dy in range(n):
            for dx in range(n):
                tt = (t + dy * 16 + dx) & 255
                for yy in range(8):
                    Y = top + dy * 8 + yy
                    for xx in range(8):
                        X = x + dx * 8 + xx
                        if 136 <= Y <= 149 and lx0 <= X < lx1 and Y < 150 and tiles[tt][yy, xx]:
                            if Y >= 136:
                                tiles[tt][yy, xx] = 0
        if top >= 144:
            px = cell_pixels(tiles, t, big)
            ys, xs = np.nonzero(px)
            if len(xs):
                fx += [x + xs.min(), x + xs.max()]
                fy += [top + ys.min(), top + ys.max()]
    assert fx, 'no flag cells'
    if side == 0:
        dx = FLAG_LEFT_P1 - min(fx)
    else:
        dx = FLAG_RIGHT_P2 - max(fx)
    dy = FLAG_TOP - min(fy)
    nd = []
    for x, y, t, a in descs:
        if y + 1 >= 144 and y + 1 < 250:
            x2, y2 = x + dx, y + dy
            assert 0 <= x2 <= 255 - (16 if a & 0x10 else 8), (x2,)
            nd.append((x2, y2 & 255, t, a))
        else:
            nd.append((x, y, t, a))
    out = bytearray(b)
    out[:8192] = enc_tiles(tiles)
    for i, d in enumerate(nd):
        out[8322 + 4 * i:8326 + 4 * i] = bytes(d)
    return out, (dx, dy)


def first(tag):
    return sorted((U2 / tag).glob('f*.png'))[0]


def compose_new(tag, side, mirror_name=False):
    """RGBA 256x224 panel from usf2 captures <tag>_4 (scroll2 only) and <tag>_1 (objects only)."""
    s2 = np.array(Image.open(first(tag + '_4')).convert('RGB'))
    ob = np.array(Image.open(first(tag + '_1')).convert('RGB'))
    a = np.zeros((224, 256, 4), np.uint8)
    # portrait 96 x 110 at CPS2 (0|288, 18) -> 80 x 112 at SNES (0|176, 16)
    px0 = 0 if side == 0 else 288
    por = Image.fromarray(s2[18:128, px0:px0 + 96]).resize((80, 112), Image.Resampling.NEAREST)
    pa = np.array(por)
    dx0 = 0 if side == 0 else 176
    a[16:128, dx0:dx0 + 80, :3] = pa
    a[16:128, dx0:dx0 + 80, 3] = 255
    # name: objects in CPS2 y 124..146 on this side (x < 192 for P1, >= 192 for P2)
    nbox = (0, 124, 150, 146) if side == 0 else (234, 124, 384, 146)
    nm = ob[nbox[1]:nbox[3], nbox[0]:nbox[2]]
    m = nm.sum(2) > 0
    ys, xs = np.nonzero(m)
    nm = nm[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    mm = m[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
    w = max(1, round(nm.shape[1] * 2 / 3))
    nmf = np.array(Image.fromarray(nm).resize((w, nm.shape[0]), Image.Resampling.NEAREST))
    mmf = np.array(Image.fromarray(mm.astype(np.uint8) * 255).resize((w, nm.shape[0]), Image.Resampling.NEAREST)) > 0
    ny1 = 135
    ny0 = ny1 - nm.shape[0] + 1
    nx0 = 4 if side == 0 else 251 - w
    reg = a[ny0:ny1 + 1, nx0:nx0 + w]
    reg[mmf, :3] = nmf[mmf]
    reg[mmf, 3] = 255
    # flag + country: the stock fighter's (already moved) flag pixels: Evil Ryu / Akuma = Japan (Ryu's), V.Ken = USA (Ken's)
    stock = {'er': 0, 'ak': 0, 'vk': 4}[tag[2:]]
    sb, _ = edit_stock(old_packet(stock + 20 * side), side)
    r = render(bytes(sb))
    fy0, fy1 = FLAG_TOP, FLAG_TOP + 32
    fx0, fx1 = (FLAG_LEFT_P1, FLAG_LEFT_P1 + 40) if side == 0 else (FLAG_RIGHT_P2 - 40, FLAG_RIGHT_P2 + 1)
    sub = r[fy0:fy1, fx0:fx1]
    m = sub[:, :, 3] > 0
    a[fy0:fy1, fx0:fx1][m] = sub[m]
    return a


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    prev = []
    for side in range(2):
        for pid in range(22):
            if pid < 16:
                b, mv = edit_stock(old_packet(pid + 20 * side), side)
            elif pid in (17, 18, 19):
                b = old_packet(pid + 20 * side)
            else:
                tag = {16: 'ak', 20: 'er', 21: 'vk'}[pid]
                a = compose_new(('p1' if side == 0 else 'p2') + tag, side)
                Image.fromarray(a).save(OUT / f'compose_{side}_{pid:02d}.png')
                data, recon, n = MSN.packet(a, side)
                b = bytearray(data)
                assert len(b) == SIZE
            (OUT / f'panel_{side}_{pid:02d}.bin').write_bytes(bytes(b))
            if pid in (0, 4, 16, 20, 21):
                prev.append(Image.fromarray(render(bytes(b))).convert('RGB'))
    c = Image.new('RGB', (256 * 5, 224 * 2))
    for i, im in enumerate(prev):
        c.paste(im, ((i % 5) * 256, (i // 5) * 224))
    c.save(OUT / 'preview.png')
    print('panels written', len(list(OUT.glob('panel_*.bin'))))


if __name__ == '__main__':
    main()
