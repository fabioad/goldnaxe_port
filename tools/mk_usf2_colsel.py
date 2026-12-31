#!/usr/bin/env python3
"""USF2 colour select panels (FRONT agent, 2026-12-06): per fighter 0..18 and side, an OBJ packet in the select
panel format (mk_select_native.py / packet.py) with
  - the fighter's stance (its group-1 anim's first step: PS1 CHR body record + sub record, 1:1 like the fight,
    raw COL indices in OBJ palette slot 0, so the runtime colours it by writing UPal[fighter][colour] to CGRAM),
  - usf2's "COLOR SELECT" header (top-left / top-right), its bar "< COLOR n >" (red box, fill = slot 1 index 4,
    rewritten per colour) in a small hand font (usf2's 8 px font fit to 2/3 is not legible),
  - the 10 number variants as 8x8 tiles: descriptors 0 and 1 are the number sprites; the runtime sets their tiles
    (U2C_DIGIT_TILE + 2 * colour, + 1).
Output big/assets-usf2/colsel/colsel_<side>_<fighter>.bin + colsel.json (bar index per fighter) + preview.png.
Fighters 17 / 18 (Evil Ryu / Violent Ken) use Ryu's / Ken's frames (FIGHTERS: same body records)."""
import json, struct, sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/tools')
from sfc_chr import Bank
from mk_opening_movie import planar_all

OUT = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front/assets-usf2/colsel')
CID = list(range(16)) + [0x20, 0x00, 0x04]
FEET_Y = 126
UI = [(0, 0, 0), (0, 0, 0), (247, 247, 247), (231, 33, 33), (90, 90, 120), (247, 247, 156), (247, 222, 66),
      (247, 173, 16), (206, 107, 0), (0, 0, 123)] + [(0, 0, 0)] * 6
FONT = {
    'C': ["01110", "10001", "10000", "10000", "10000", "10001", "01110"],
    'O': ["01110", "10001", "10001", "10001", "10001", "10001", "01110"],
    'L': ["10000", "10000", "10000", "10000", "10000", "10000", "11111"],
    'R': ["11110", "10001", "10001", "11110", "10100", "10010", "10001"],
    'S': ["01111", "10000", "10000", "01110", "00001", "00001", "11110"],
    'E': ["11111", "10000", "10000", "11110", "10000", "10000", "11111"],
    'T': ["11111", "00100", "00100", "00100", "00100", "00100", "00100"],
    '0': ["01110", "10011", "10101", "10101", "10101", "11001", "01110"],
    '1': ["00100", "01100", "00100", "00100", "00100", "00100", "01110"],
    '2': ["01110", "10001", "00001", "00110", "01000", "10000", "11111"],
    '3': ["11110", "00001", "00001", "01110", "00001", "00001", "11110"],
    '4': ["00010", "00110", "01010", "10010", "11111", "00010", "00010"],
    '5': ["11111", "10000", "11110", "00001", "00001", "10001", "01110"],
    '6': ["00110", "01000", "10000", "11110", "10001", "10001", "01110"],
    '7': ["11111", "00001", "00010", "00100", "01000", "01000", "01000"],
    '8': ["01110", "10001", "10001", "01110", "10001", "10001", "01110"],
    '9': ["01110", "10001", "10001", "01111", "00001", "00010", "01100"],
    ' ': ["00000"] * 7,
}


def stance_frame_parts(cid):
    d = json.load(open(f'@@ROOT@@/inputs/home/oldman/sfc/build/anim/{cid:02X}.json'))
    g1 = [g for g in d['groups'] if g['group'] == 1][0]
    a = g1['anims'][0]
    seq = d['scripts'][a]['seq'] if a in d['scripts'] else [a]
    f = d['steps'][seq[0]]['frame']
    parts = [f & 0x1FF]
    if f & 0x7000:
        parts.append((f & 0x1FF) + ((f >> 12) & 7))
    return parts


def stance_index(cid):
    """(H, W) uint8 COL indices of the stance, cropped, + feet row offset."""
    b = Bank(cid)
    can = np.zeros((320, 320), np.uint8)
    ox, oy = 160, 260
    for rec in stance_frame_parts(cid):
        f = b.body[rec]
        b.load(f)
        for gx, gy, n in f.cells():
            t = f.tile(n)
            for y in range(16):
                for x in range(16):
                    c = t[y][x]
                    if c:
                        can[oy + f.y + gy * 16 + y, ox + f.x + gx * 16 + x] = c
    ys, xs = np.nonzero(can)
    return can[ys.min():ys.max() + 1, xs.min():xs.max() + 1], oy - ys.min()


def text(img, pal_img, s, x, y, fg, outline=1):
    """draw string with the 5x7 font, 1-px outline (index outline), glyph pitch 6."""
    for k, ch in enumerate(s):
        g = FONT[ch]
        for j, row in enumerate(g):
            for i, v in enumerate(row):
                if v == '1':
                    X, Y = x + k * 6 + i, y + j
                    for dy in (-1, 0, 1):
                        for dx in (-1, 0, 1):
                            if img[Y + dy, X + dx] == 0:
                                img[Y + dy, X + dx] = outline
                                pal_img[Y + dy, X + dx] = 1
    for k, ch in enumerate(s):
        for j, row in enumerate(FONT[ch]):
            for i, v in enumerate(row):
                if v == '1':
                    img[y + j, x + k * 6 + i] = fg
                    pal_img[y + j, x + k * 6 + i] = 1


def build(fighter, side, colours):
    idx = np.zeros((224, 256), np.uint8)       # pixel index
    slot = np.zeros((224, 256), np.uint8)      # OBJ palette slot (0 fighter, 1 UI)
    st, feet = stance_index(CID[fighter])
    if side == 1:
        st = st[:, ::-1]
    h, w = st.shape
    cx = 40 if side == 0 else 215
    x0 = max(0, min(256 - w, cx - w // 2))
    y0 = FEET_Y - h + 1
    clip = max(0, -y0)
    idx[max(0, y0):FEET_Y + 1, x0:x0 + w][st[clip:] > 0] = st[clip:][st[clip:] > 0]
    # header "COLOR SELECT" (usf2: top-left, yellow on dark blue shadow)
    hx = 3 if side == 0 else 256 - 3 - 12 * 6
    if y0 < 12:                              # a tall stance (Sagat, T.Hawk): the header beside it, not over it
        hx = x0 + w + 2 if side == 0 else x0 - 2 - 12 * 6
    hdr = np.zeros_like(idx)
    hsl = np.zeros_like(idx)
    text(hdr, hsl, 'COLOR SELECT', hx, 3, 6, outline=9)
    m = hdr > 0
    idx[m] = hdr[m]
    slot[m] = 1
    # bar: < [ COLOR    ] >   red box 60 x 11, fill index 4; number area left blank (digit sprites)
    bx0 = 6 if side == 0 else 256 - 6 - 68
    by0 = FEET_Y + 2
    bar = np.zeros_like(idx)
    bar[by0:by0 + 11, bx0 + 4:bx0 + 64] = 3
    bar[by0 + 1:by0 + 10, bx0 + 5:bx0 + 63] = 4
    for j in range(5):                                       # arrows
        bar[by0 + 3 + j, bx0 + 1 + abs(j - 2)] = 2
        bar[by0 + 3 + j, bx0 + 66 - abs(j - 2)] = 2
        if j in (1, 2, 3):
            bar[by0 + 3 + j, bx0 + 2 + abs(j - 2)] = 2
            bar[by0 + 3 + j, bx0 + 65 - abs(j - 2)] = 2
    bsl = np.zeros_like(idx)
    text(bar, bsl, 'COLOR', bx0 + 9, by0 + 2, 2, outline=1)
    m = bar > 0
    idx[m] = bar[m]
    slot[m] = 1
    # number sprites: two 8x8 tiles at (nx, by0 + 1); variants rendered separately
    nx = bx0 + 9 + 6 * 6
    digits = []
    for c in range(10):
        dimg = np.zeros((10, 16), np.uint8)
        dsl = np.zeros_like(dimg)
        t = np.zeros((12, 20), np.uint8)
        ts = np.zeros_like(t)
        text(t, ts, f'{c + 1:<2d}'.replace(' ', ' '), 2, 2, 2, outline=1)
        dimg = t[1:9, 1:17]                                   # 8 rows x 16 cols around the glyphs (rows 2..8)
        digits.append(dimg.copy())
    # --- packing: 16x16 cells on a 16-px grid over (idx, slot); digit tiles in reserved slots
    cells = []
    for y in range(0, 224, 16):
        for x in range(0, 256, 16):
            blk = idx[y:y + 16, x:x + 16]
            if blk.any():
                sl = slot[y:y + 16, x:x + 16][blk > 0]
                cells.append((x, y, blk.copy(), int(np.bincount(sl).argmax()), (sl != sl[0]).any()))
    tiles = np.zeros((256, 8, 8), np.uint8)
    descs = []
    # digit tiles: reserve the last 5 16x16 slots (59..63) -> 20 8x8 tiles
    dig_base = None
    slots = [(c // 8) * 32 + (c % 8) * 2 for c in range(64)]
    dslots = slots[59:64]
    dtiles = []
    for s in dslots:
        dtiles += [s, s + 1, s + 16, s + 17]
    for c in range(10):
        a, b = dtiles[2 * c], dtiles[2 * c + 1]
        tiles[a] = digits[c][:, :8]
        tiles[b] = digits[c][:, 8:]
    side_bits = 9 if side else 0
    # descriptors 0 / 1: the number (colour 1 shown first)
    for k in range(2):
        descs.append((nx + 8 * k, (by0 + 1 - 1) & 255, dtiles[k], 0x20 + 1 * 2 + side_bits))
    used = 0
    extra = []
    for s_ in slots[len(cells):59][::-1]:
        extra += [s_, s_ + 1, s_ + 16, s_ + 17]
    for (x, y, blk, sl, mixed) in cells:
        assert used < 59, 'too many cells'
        n = slots[used]
        used += 1
        if mixed:
            # split into 8x8 sub tiles, each with its own slot
            for dy in range(2):
                for dx in range(2):
                    sub = blk[dy * 8:dy * 8 + 8, dx * 8:dx * 8 + 8]
                    if not sub.any():
                        continue
                    ssub = slot[y + dy * 8:y + dy * 8 + 8, x + dx * 8:x + dx * 8 + 8]
                    present = sorted(set(ssub[sub > 0].tolist()))
                    for k, ps in enumerate(present):
                        part = np.where((sub > 0) & (ssub == ps), sub, 0)
                        if k == 0:
                            t = n + dy * 16 + dx
                        else:                      # a second palette in this 8x8: an overlapping sprite (UI first)
                            t = extra.pop()
                        tiles[t] = part
                        d = (x + dx * 8, (y + dy * 8 - 1) & 255, t, 0x20 + int(ps) * 2 + side_bits)
                        if ps == 1:
                            descs.insert(2, d)    # UI in front of the stance (earlier OAM entries win)
                        else:
                            descs.append(d)
        else:
            for dy in range(2):
                for dx in range(2):
                    tiles[n + dy * 16 + dx] = blk[dy * 8:dy * 8 + 8, dx * 8:dx * 8 + 8]
            descs.append((x, (y - 1) & 255, n, 0x30 + sl * 2 + side_bits))
    assert len(descs) <= 64, (fighter, side, len(descs))
    pal = np.zeros((4, 16), np.uint16)
    pal[0] = colours                       # placeholder (runtime writes UPal[f][c])
    for i, c in enumerate(UI):
        q = [min(31, (v * 31 + 127) // 255) for v in c]
        pal[1, i] = q[0] | (q[1] << 5) | (q[2] << 10)
    data = planar_all(tiles).tobytes() + pal.astype('<u2').tobytes() + struct.pack('<H', len(descs)) + \
        b''.join(bytes(d) for d in descs).ljust(256, b'\0')
    assert len(data) == 8578
    # bar fill index: the most frequent stance index outside the outline (darkest) colour
    hist = np.bincount(st[st > 0], minlength=16)
    return data, dtiles[0], idx, slot, hist


def main():
    import re
    OUT.mkdir(parents=True, exist_ok=True)
    inc = open('@@ROOT@@/inputs/mnt/data/sfc-usf2-front/work/data/pal_all.inc').read()
    meta = {}
    prev = []
    for f in range(19):
        cid = CID[f]
        m = re.search(f'PL{cid:02X}_COL_S0_BODY: \\.dw (.*)', inc)
        cols = [int(x.strip().lstrip('$'), 16) for x in m.group(1).split(',')]
        for side in range(2):
            data, dt, idx, slot, hist = build(f, side, cols)
            (OUT / f'colsel_{side}_{f:02d}.bin').write_bytes(data)
            if side == 0:
                meta[f] = dict(digit_tile0=int(dt), hist=hist.tolist())
                rgb = np.zeros((224, 256, 3), np.uint8)
                for y, x in zip(*np.nonzero(idx)):
                    v = cols[idx[y, x]] if slot[y, x] == 0 else 0x7FFF
                    rgb[y, x] = [(v & 31) * 8, (v >> 5 & 31) * 8, (v >> 10 & 31) * 8]
                prev.append(Image.fromarray(rgb[:150, :100]))
    json.dump(meta, open(OUT / 'colsel.json', 'w'))
    c = Image.new('RGB', (100 * 10, 150 * 2))
    for i, im in enumerate(prev):
        c.paste(im, ((i % 10) * 100, (i // 10) * 150))
    c.save(OUT / 'preview.png')
    print('colsel panels', len(list(OUT.glob('colsel_*.bin'))))


if __name__ == '__main__':
    main()
