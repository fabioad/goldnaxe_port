#!/usr/bin/env python3
"""USF2 select screen assets (FRONT agent, 2026-12-06).

1. BG1 record: the port's arcade select record (SELWALL SW_SELA: PS1 layout, map, PLAYER SELECT) with the 8x2 PS1
   grid replaced by usf2's 10x2 grid (cells rebuilt from a clean usf2 capture: scroll2+scroll3 only, PC_LAYERMASK=12;
   each cell's 31-px inner picture NEAREST-fit to 20/21 px, borders redrawn at the SNES cell boundaries). Grid rows sit
   where the PS1 grid sits (y 152..215); palettes 1/3/5/6 (the PS1 grid's) are redesigned for it, 0/2/4 kept.
   Palette 7 = the BG2 cursor colours (blinked by the NMI).
2. BG2 cursor art (usf2's OBJ cursors fit to the SNES cells): P1 red corners + "1P" tab above, P2 orange corners +
   side ticks + "2P" tab below, plus the 1P / 2P side labels; tiles + per-(player, cell) map patches + P1/P2 merge
   pairs in the format of arcade_cursor.inc (labels Usf2Cursor*).
Outputs to big/assets-usf2/select/: sela_usf2.bin (record), usf2_cursor.bin, usf2_cursor.inc, previews.
usage: python3 -I mk_usf2_select.py
"""
import sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, str(Path(__file__).resolve().parent))
from snesgfx import dec_tiles, enc_tiles, dec_pal, render

BIG = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front')
OUT = BIG / 'assets-usf2/select'
MSU = BIG / 'media/ssf2t_snes_port.msu'
SELA_BASE, SELA_BYTES = 311361536, 21088
U2 = BIG / 'runs/u2'
BX = [24 + round(i * 207 / 10) for i in range(11)]          # cell borders (SNES x): tile-clear of the side labels
ROWY = [152, 184]                                            # cell top borders (SNES y); bottom border 215
GREY = (189, 189, 189)
import os
GRID_PALS = [int(v) for v in os.environ.get('GRID_PALS', '1,3,5').split(',')]
# palette 7: 0 transparent, 1 P1 fill, 2 P1 outline, 3 P2 fill, 4 P2 outline, 5 label shadow, 6 1P label, 7 2P label
CUR_PAL = [(0, 0, 0), (247, 0, 0), (247, 156, 206), (222, 140, 0), (247, 222, 107), (0, 0, 123), (247, 0, 0),
           (247, 247, 0)] + [(0, 0, 0)] * 8
# palette 6 (when free): P2's cursor tiles drawn with P1's shapes (indices 1 / 2 = P2 fill / outline)
CUR_PAL6 = [(0, 0, 0), (222, 140, 0), (247, 222, 107)] + [(0, 0, 0)] * 13


def q5(c):
    return tuple(int(v) * 31 // 255 * 255 // 31 for v in c)  # not used for matching, only preview


def cells_xy():
    """cell index 0..19 -> (x0 border, x1 border, y0 border, y1 border) in SNES pixels."""
    out = []
    for r in range(2):
        for c in range(10):
            out.append((BX[c], BX[c + 1], ROWY[r], ROWY[r] + 32 if r == 0 else 215))
    return out


def grid_image():
    """RGBA 256x224 with only the new grid (borders + 20 cells)."""
    src = np.array(Image.open(sorted((U2 / 'band12').glob('f*.png'))[0]).convert('RGB'))
    img = np.zeros((224, 256, 4), np.uint8)
    x0, x1 = BX[0], BX[10]
    img[152:216, x0:x1 + 1, :3] = GREY
    img[152:216, x0:x1 + 1, 3] = 255
    for r in range(2):
        sy0 = 161 + 32 * r                     # usf2 inner rows 161..190 / 193..222
        dy0 = ROWY[r] + 1 if r == 0 else 185   # PS1/SNES inner rows 153..182 / 185..214
        for c in range(10):
            sx0 = 33 + 32 * c                  # usf2 inner columns sx0..sx0+30
            dx0, dx1 = BX[c] + 1, BX[c + 1]    # SNES inner columns dx0..dx1-1
            w = dx1 - dx0
            for j in range(w):
                sx = sx0 + min(30, int((j + 0.5) * 31 / w))
                img[dy0:dy0 + 30, dx0 + j, :3] = src[sy0:sy0 + 30, sx]
    return img


def kmeans(px, k, iters=12, seed=1):
    rng = np.random.default_rng(seed)
    px = px.astype(np.float32)
    u = np.unique(px, axis=0)
    if len(u) <= k:
        return np.concatenate([u, np.repeat(u[:1], k - len(u), 0)]) if len(u) else np.zeros((k, 3), np.float32)
    c = u[rng.choice(len(u), k, replace=False)]
    for _ in range(iters):
        d = ((px[:, None] - c[None]) ** 2).sum(-1)
        a = d.argmin(1)
        for i in range(k):
            if (a == i).any():
                c[i] = px[a == i].mean(0)
    return c


def snap(c):
    q = np.clip(np.round(np.asarray(c, np.float32) * 31 / 255), 0, 31).astype(np.int32)
    return q * 255 // 31


def build_record():
    f = open(MSU, 'rb')
    f.seek(SELA_BASE)
    b = f.read(SELA_BYTES)
    tb = SELA_BYTES - 2048 - 256
    tiles = dec_tiles(b[:tb])
    mapw = np.frombuffer(b[tb:tb + 2048], '<u2').copy()
    palb = bytearray(b[tb + 2048:])
    pal = dec_pal(bytes(palb)).astype(np.int32)       # 128 x 3
    # old picture as (index, palette) per pixel
    idx = np.zeros((256, 256), np.int32)   # 32 rows of tiles (map is 32x32)
    pn = np.zeros((256, 256), np.int32)
    for ty in range(32):
        for tx in range(32):
            w = int(mapw[ty * 32 + tx])
            t = tiles[w & 0x3FF]
            if w & 0x4000: t = t[:, ::-1]
            if w & 0x8000: t = t[::-1]
            idx[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8] = t
            pn[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8] = (w >> 10) & 7
    grid = grid_image()
    gm = grid[:, :, 3] > 0
    newpal = pal.copy()
    # design palettes 1,3,5,6 from the grid's fully-covered tiles
    band_tiles = []
    for ty in range(19, 27):
        for tx in range(2, 30):
            m = gm[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            if m.all():
                band_tiles.append(grid[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8, :3].reshape(64, 3).astype(np.float32))
    T = np.array(band_tiles)
    free = GRID_PALS
    NP = len(free)
    feat = np.concatenate([T.mean(1), T.std(1) * .5], 1)
    g = kmeans(feat, NP).astype(np.float32)
    grp = ((feat[:, None] - g[None]) ** 2).sum(-1).argmin(1)
    P = np.zeros((NP, 15, 3), np.float32)
    for it in range(4):
        for p in range(NP):
            px = T[grp == p].reshape(-1, 3) if (grp == p).any() else T.reshape(-1, 3)
            P[p] = snap(kmeans(px, 15, iters=10, seed=p + it))
        # reassign tiles to the palette with the least error
        err = np.stack([((T[:, :, None] - P[p][None, None]) ** 2).sum(-1).min(-1).sum(-1) for p in range(NP)], 1)
        grp = err.argmin(1)
    for k, p in enumerate(free):
        newpal[p * 16 + 1:p * 16 + 16] = P[k]
    newpal[7 * 16:8 * 16] = np.array(CUR_PAL)
    if 6 not in GRID_PALS:
        newpal[6 * 16:7 * 16] = np.array(CUR_PAL6)
    # new picture: per tile choose content
    out_tiles = []
    tile_ids = {}
    newmap = mapw.copy()

    def add_tile(t):
        key = t.tobytes()
        if key not in tile_ids:
            tile_ids[key] = len(out_tiles)
            out_tiles.append(t)
        return tile_ids[key]
    recon = np.zeros((224, 256, 3), np.uint8)
    for ty in range(32):
        for tx in range(32):
            ys, xs = slice(ty * 8, ty * 8 + 8), slice(tx * 8, tx * 8 + 8)
            if ty < 28 and gm[ys, xs].any():
                m = gm[ys, xs]
                oldop = (idx[ys, xs] > 0) & ~m
                want = grid[ys, xs, :3].astype(np.float32)
                best = None
                for p in [0, 1, 2, 3, 4, 5, 6] if 6 in GRID_PALS else [0, 1, 2, 3, 4, 5]:
                    if oldop.any() and not (pn[ys, xs][oldop] == p).all():
                        continue  # old opaque pixels keep their palette
                    cols = newpal[p * 16 + 1:p * 16 + 16].astype(np.float32)
                    d = ((want[:, :, None] - cols[None, None]) ** 2).sum(-1)
                    e = float(d.min(-1)[m].sum())
                    if best is None or e < best[0]:
                        best = (e, p, d.argmin(-1) + 1)
                _, p, ii = best
                t = np.where(m, ii, np.where(oldop, idx[ys, xs], 0)).astype(np.uint8)
                newmap[ty * 32 + tx] = (newmap[ty * 32 + tx] & 0x2000) | (p << 10) | add_tile(t)
            else:
                w = int(mapw[ty * 32 + tx])
                t = tiles[w & 0x3FF]
                newmap[ty * 32 + tx] = (w & 0xE000 & ~0x0000) | (w & 0x1C00) | add_tile(t)
    assert len(out_tiles) <= 768, len(out_tiles)
    tb = enc_tiles(np.array(out_tiles))
    from snesgfx import enc_pal
    pb = enc_pal(newpal)
    rec = tb + newmap.astype('<u2').tobytes() + pb
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'sela_usf2.bin').write_bytes(rec)
    img = render(np.array(out_tiles), newmap, dec_pal(pb))
    Image.fromarray(img[:224, :, :3]).save(OUT / 'sela_usf2_bg1.png')
    Image.fromarray(grid).save(OUT / 'grid_rgba.png')
    print('record tiles', len(out_tiles), 'bytes', len(rec), 'tile bytes', len(tb))
    return len(tb)


# ------------------------------------------------------------------ cursors
def usf2_glyph(frame, box):
    a = np.array(Image.open(frame).convert('RGB')).astype(np.int32)
    x0, y0, x1, y1 = box
    return a[y0:y1, x0:x1], x0, y0


CORNER = [".5555.",
          "511115",
          "51555.",
          "515...",
          "515...",
          "515...",
          "515...",
          ".5...."]
TICK = [".5..",
        "515.",
        "515.",
        "515.",
        "5155",
        "5111",
        "5111",
        "5155",
        "515.",
        "515.",
        "515.",
        ".5.."]


def stamp(ov, glyph, x, y, fill, line, hflip=False, vflip=False):
    g = [r[::-1] if hflip else r for r in glyph]
    if vflip:
        g = g[::-1]
    for j, r in enumerate(g):
        for i, ch in enumerate(r):
            if ch == '1':
                ov[y + j, x + i] = fill
            elif ch == '5':
                ov[y + j, x + i] = line


def cursor_overlay(player, cell, src=None):
    """palette-7 index overlay (224x256) of one player's cursor on one cell: usf2's corner brackets (P1 red / pink,
    P2 orange / yellow + the side ticks), at SNES scale (arms 6 x 8 px). The usf2 "1P"/"2P" tabs are not drawn
    (BG2 has 128 tiles; the side labels name the players)."""
    ov = np.zeros((224, 256), np.uint8)
    x0, x1, y0, y1 = cells_xy()[cell]
    fill, line = (1, 2) if player == 0 else (3, 4)
    w = len(CORNER[0])
    stamp(ov, CORNER, x0, y0, fill, line)
    stamp(ov, CORNER, x1 - w + 1, y0, fill, line, hflip=True)
    stamp(ov, CORNER, x0, y1 - 7, fill, line, vflip=True)
    stamp(ov, CORNER, x1 - w + 1, y1 - 7, fill, line, hflip=True, vflip=True)
    if player == 1 and os.environ.get('TICKS', '0') == '1':
        ym = (y0 + y1) // 2 - 6
        ym = (ym // 8) * 8 + 1 if (ym % 8) else ym + 1   # keep the tick inside two tile rows
        stamp(ov, TICK, x0, ym, fill, line)
        stamp(ov, TICK, x1 - len(TICK[0]) + 1, ym, fill, line, hflip=True)
    return ov


def side_label(player):
    f = sorted((U2 / 'lab').glob('f*.png'))[0]
    a = np.array(Image.open(f).convert('RGB')).astype(np.int32)
    ov = np.zeros((224, 256), np.uint8)
    box = (0, 185, 32, 199) if player == 0 else (352, 185, 384, 199)
    for y in range(box[1], box[3]):
        for x in range(box[0], box[2]):
            c = tuple(int(v) for v in a[y, x])
            k = {(0, 0, 123): 5, (247, 0, 0): 6, (247, 247, 0): 7}.get(c)
            if k:
                X = int(x * 2 / 3)
                ov[y - 8, X] = k
    return ov


def tiles_of(ov):
    """{(ty,tx): 8x8 tile} for non-empty tiles."""
    out = {}
    for ty in range(28):
        for tx in range(32):
            t = ov[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            if t.any():
                out[(ty, tx)] = t.copy()
    return out


def build_cursors():
    p1src = usf2_glyph(U2 / 'walk1/f02710.png', (56, 150, 104, 196))
    # P2 from the frame where it is yellow (p2top f02870), cell 2
    p2src = usf2_glyph(U2 / 'p2top/f02870.png', (94, 146, 134, 200))
    tiles = [np.zeros((8, 8), np.uint8)]   # tile 0 = empty
    ids = {tiles[0].tobytes(): 0}

    def tid(t):
        """tile word without priority/palette: tile number | H flip $4000 | V flip $8000 (flip-aware dedupe)"""
        for fl, v in ((0, t), (0x4000, t[:, ::-1]), (0x8000, t[::-1]), (0xC000, t[::-1, ::-1])):
            k = np.ascontiguousarray(v).tobytes()
            if k in ids:
                return ids[k] | fl
        ids[t.tobytes()] = len(tiles)
        tiles.append(t)
        return len(tiles) - 1
    per = {}
    labels = {}
    for p in range(2):
        labels[p] = tiles_of(side_label(p))
        for t in labels[p].values():
            tid(t)
    for p in range(2):
        for c in range(20):
            ov = cursor_overlay(p, c)
            per[(p, c)] = tiles_of(ov)
            assert not (set(per[(p, c)]) & set(labels[0]) or set(per[(p, c)]) & set(labels[1])), 'label / cursor tile overlap'
            for t in per[(p, c)].values():
                tid(t)
    print('base tiles', len(tiles))
    pairs = {}
    skipped = []
    for c1 in range(20):
        for c2 in range(20):
            if c1 == c2:
                continue
            a, b = per[(0, c1)], per[(1, c2)]
            for pos in set(a) & set(b):
                m = np.where(b[pos] > 0, b[pos], a[pos])
                key = (tid(a[pos]), tid(b[pos]))
                if key not in pairs:
                    before = len(tiles)
                    mt = tid(m)
                    if len(tiles) > 128:          # budget: BG2 has 128 tiles; without a merge P2's tile wins
                        tiles.pop()
                        ids.pop(m.tobytes(), None)
                        skipped.append((c1, c2, pos))
                        continue
                    pairs[key] = mt
    n = len(tiles)
    print('cursor tiles', n, 'merge pairs', len(pairs), 'unmerged (P2 tile wins)', len(skipped), sorted(set((a, b) for a, b, _ in skipped)))
    assert n <= 128, n
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / 'usf2_cursor.bin').write_bytes(enc_tiles(np.array(tiles[1:]) if False else np.array(tiles)))
    word = lambda t: 0x3C00 | t        # priority + palette 7 (as arcade_cursor.inc); t carries the flip bits
    lines = ['; generated by tools/mk_usf2_select.py (USF2 FRONT): BG2 cursor patches, (map byte offset, tile word)',
             '; index = player * 20 + cell (cell = usf2 grid cell 0..19); tiles in usf2_cursor.bin (tile 0 empty)',
             '; 40 / 41 = the 1P / 2P side labels (drawn for each active player, never shared with a cursor tile)',
             'Usf2CursorPatchPtrs:']
    lines.append('  .DW ' + ', '.join(f'Usf2CursorPatch{i}-Usf2CursorPatchData' for i in range(42)))
    lines.append('Usf2CursorPatchData:')
    for p in range(2):
        for c in range(20):
            i = p * 20 + c
            ent = []
            for (ty, tx), t in sorted(per[(p, c)].items()):
                ent += [f'${(ty * 32 + tx) * 2:04X}', f'${word(tid(t)):04X}']
            lines.append(f'Usf2CursorPatch{i}:')
            lines.append('  .DW ' + ', '.join(ent + ['$FFFF']))
    for p in range(2):
        ent = []
        for (ty, tx), t in sorted(labels[p].items()):
            ent += [f'${(ty * 32 + tx) * 2:04X}', f'${word(tid(t)):04X}']
        lines.append(f'Usf2CursorPatch{40 + p}:')
        lines.append('  .DW ' + ', '.join(ent + ['$FFFF']))
    lines.append('Usf2CursorOverlapPairs:')
    for (a, b), m in sorted(pairs.items()):
        lines.append(f'  .DW ${word(a):04X}, ${word(b):04X}, ${word(m):04X}')
    lines.append('Usf2CursorOverlapPairsEnd:')
    # cell rectangles for code (x0, x1, y0, y1) and the grid order
    (OUT / 'usf2_cursor.inc').write_text('\n'.join(lines) + '\n')
    # preview
    prev = np.array(Image.open(OUT / 'sela_usf2_bg1.png').convert('RGB'))
    for p, c in ((0, 1), (1, 12)):
        for (ty, tx), t in per[(p, c)].items():
            for y in range(8):
                for x in range(8):
                    if t[y, x]:
                        prev[ty * 8 + y, tx * 8 + x] = CUR_PAL[t[y, x]]
    for (ty, tx), t in per[(0, 5)].items():
        b = per[(1, 6)].get((ty, tx))
        if b is not None:
            t = np.where(b > 0, b, t)
        for y in range(8):
            for x in range(8):
                if t[y, x]:
                    prev[ty * 8 + y, tx * 8 + x] = CUR_PAL[t[y, x]]
    for (ty, tx), t in per[(1, 6)].items():
        if (ty, tx) in per[(0, 5)]:
            continue
        for y in range(8):
            for x in range(8):
                if t[y, x]:
                    prev[ty * 8 + y, tx * 8 + x] = CUR_PAL[t[y, x]]
    Image.fromarray(prev).resize((768, 672), Image.NEAREST).save(OUT / 'preview_cursors.png')


if __name__ == '__main__':
    build_record()
    build_cursors()
