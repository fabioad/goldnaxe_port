#!/usr/bin/env python3
"""(USF2 c) Options / Backup switch records: the PS1 "SUPER" wallpaper -> usf2's "ULTRA" one (the VS screen's,
big/assets-usf2/vs/vs_ultra.bin), at the menus' darker tone.

Layouts (backup_switch.asm):
  Options  OPTIONS_SWITCH_OFFSET: tiles (one set, VRAM word 0) + 3 maps + 3 x 256 B palettes.
           Map j goes to VRAM $7000 + j*$400; page x (0 OPTION, 1 BUTTON CONFIG, 2 SCREEN ADJUST) shows the map at
           OptionsSwitchMapBases[x] = $78/$74/$70 -> map 2-x, with palette x.
  Backup   BACKUP_SWITCH_OFFSET: tiles A (VRAM 0, pages 0-2) + tiles B (VRAM $4000, pages 3-5), then 6 x (map, 256 B
           palette); page n = (map n, palette n).
Facts used (checked on the v44 media): the menu wallpaper = the VS record's SUPER wallpaper with every colour 7 steps
darker (5-bit, per channel); its 7 colours occur ONLY as wallpaper (text uses other colours: outline/shadow $0083 etc.).
vs_ultra has the same 7-step colour ladder. So: every pixel whose colour is one of the page's 7 wallpaper colours is
replaced by the ULTRA wallpaper pixel's ladder colour; palettes stay as they are (each cell keeps its palette when
it holds the needed colours, else the first palette that does); tiles are re-indexed and de-duplicated per group
(with H/V flips). The SCREEN ADJUST page has no wallpaper and comes out unchanged.
Out: big/assets-usf2/extra/{options_switch.bin, backup_switch.bin, winquote_ultra.bin, wall.inc} + runs/wall_*.png.
usage: python3 -I mk_usf2_wall.py"""
import sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, str(Path(__file__).resolve().parent))
from snesgfx import dec_tiles, enc_tiles, dec_pal, render
B = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front'); M = B / 'media/ssf2t_snes_port.msu'
OPT, OPT_T = 284486656, 25664
BK, BK_T1, BK_T2 = 194588172, 27776, 18464
f = open(M, 'rb')
def rd(o, n):
    f.seek(o); return f.read(n)
def p5b(pal):                     # 128 x (r, g, b) 5-bit -> 256 B
    pal = np.asarray(pal, np.int32)
    return (pal[:, 0] | (pal[:, 1] << 5) | (pal[:, 2] << 10)).astype('<u2').tobytes()

def pal5(b):                      # 256 B -> 128 x (r, g, b) 5-bit
    v = np.frombuffer(b, '<u2').astype(np.int32)
    return np.stack([v & 31, (v >> 5) & 31, (v >> 10) & 31], 1)

# ULTRA wallpaper as ladder classes 0..6 (256 x 256, 128-line period), its colours sorted dark -> light
u = (B / 'assets-usf2/vs/vs_ultra.bin').read_bytes(); ut = len(u) - 2304
ut_tiles = dec_tiles(u[:ut]); umap = np.frombuffer(u[ut:ut + 2048], '<u2'); upal = pal5(u[ut + 2048:])
ladder_u = [tuple(int(x) for x in c) for c in upal[1:8]]
assert len(set(ladder_u)) == 7
uidx = np.zeros((256, 256), np.int32)
for ty in range(32):
    for tx in range(32):
        w = int(umap[ty * 32 + tx]); t = ut_tiles[w & 0x3FF]
        if w & 0x4000: t = t[:, ::-1]
        if w & 0x8000: t = t[::-1]
        assert ((w >> 10) & 7) == 0
        uidx[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8] = t
assert uidx.min() >= 1 and uidx.max() <= 7, 'vs_ultra: every pixel one of the 7 wallpaper colours'
uidx -= 1
# the SUPER VS record's ladder (7 colours) -> menu ladder = 7 steps darker
v = rd(193081900, 10080 + 2304); spal = pal5(v[10080 + 2048:])
ladder_s = [tuple(int(x) for x in c) for c in spal[1:8]]
menu_ladder = [tuple(max(int(x) - 7, 0) for x in c) for c in ladder_s]
print('SUPER VS ladder', ladder_s, '\nULTRA ladder', ladder_u, '\nmenu ladder', menu_ladder)

def page_cells(tiles, mapw, pal):
    """-> (28*32) list of (palette, 8x8 array of 5-bit colours), using flips."""
    out = []
    for i in range(28 * 32):
        w = int(mapw[i]); t = tiles[w & 0x3FF]
        if w & 0x4000: t = t[:, ::-1]
        if w & 0x8000: t = t[::-1]
        p = (w >> 10) & 7
        px = pal[p * 16 + t]
        px[t == 0] = pal[0]                           # index 0 = backdrop
        out.append((p, w & 0x2000, px))
    return out

def swap_page(cells, pal, name, ladder=None):
    ladder = ladder or menu_ladder
    wall = set(ladder)
    allc = set(tuple(c) for _, _, px in cells for c in px.reshape(-1, 3))
    seen = sorted(wall & allc)
    print(name, 'wallpaper colours on page', len(seen), 'of 7')
    out, nwall = [], 0
    for i, (p, pri, px) in enumerate(cells):
        ty, tx = divmod(i, 32)
        k = px[..., 0] * 1024 + px[..., 1] * 32 + px[..., 2]
        m = np.isin(k, [c[0] * 1024 + c[1] * 32 + c[2] for c in wall])
        if m.any():
            new = px.copy()
            cls = uidx[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            new[m] = np.array(ladder)[cls[m]]
            px = new; nwall += int(m.sum())
        out.append((p, pri, px))
    print(name, 'wallpaper pixels replaced', nwall, 'of', 28 * 32 * 64)
    return out

def repair(cells, pal, name):
    """A palette may lack a wallpaper colour its cells now need: put it into a slot no cell of this page uses; a palette
    without enough free slots hands cells (pure wallpaper first) to another palette that can take their colours.
    -> (cells with their palette, palette)."""
    pal = pal.copy()
    bd = tuple(int(x) for x in pal[0])
    cols = [set(tuple(int(x) for x in c) for c in px.reshape(-1, 3)) - {bd} for _, _, px in cells]
    asg = [p for p, _, _ in cells]
    wallonly = [c <= set(menu_ladder) for c in cols]
    def need(p):
        s = set()
        for i, q in enumerate(asg):
            if q == p:
                s |= cols[i]
        return s
    for p in range(8):
        order = sorted((i for i, q in enumerate(asg) if q == p), key=lambda i: (not wallonly[i], len(cols[i])))
        k = 0
        while len(need(p)) > 15:
            i = order[k]; k += 1
            for q in range(8):
                if q != p and len(need(q) | cols[i]) <= 15:
                    asg[i] = q; break
        if k:
            print(f'  {name}: palette {p} over 15 colours: {k} cell(s) moved to other palettes')
    for p in range(8):
        nd = need(p)
        have = {tuple(int(x) for x in pal[p * 16 + j]): j for j in range(15, 0, -1)}
        miss = sorted(nd - set(have))
        if not miss:
            continue
        used = set(have[c] for c in nd if c in have)
        free = [j for j in range(1, 16) if j not in used]
        assert len(free) >= len(miss), (name, p)
        for c, j in zip(miss, free):
            pal[p * 16 + j] = c
        print(f'  {name}: palette {p} gets {len(miss)} colour(s) {miss} in slots {free[:len(miss)]}')
    return [(asg[i], pri, px) for i, (_, pri, px) in enumerate(cells)], pal

def encode(pages, pal_sets):
    """pages: list of cell lists; pal_sets: per page the 128 x 3 5-bit palette. -> tiles, maps."""
    tiles, ids, maps = [np.zeros((8, 8), np.uint8)], {np.zeros((8, 8), np.uint8).tobytes(): (0, 0)}, []
    moved = 0
    for cells, pal in zip(pages, pal_sets):
        lut = []
        bd = tuple(int(x) for x in pal[0])        # index 0 shows the backdrop (CGRAM 0) in every palette
        for p in range(8):
            d = {}
            for j in range(15, 0, -1):            # first index wins for duplicates
                d[tuple(int(x) for x in pal[p * 16 + j])] = j
            d[bd] = 0
            lut.append(d)
        m = np.zeros(1024, np.uint16)
        for i, (p, pri, px) in enumerate(cells):
            cols = set(tuple(int(x) for x in c) for c in px.reshape(-1, 3))
            order = [p] + [q for q in range(8) if q != p]
            for q in order:
                if cols <= set(lut[q]):
                    break
            else:
                raise SystemExit(f'cell {i}: no palette holds {cols - set(lut[p])}')
            if q != p:
                moved += 1
            idx = np.array([[lut[q][tuple(int(x) for x in c)] for c in row] for row in px], np.uint8)
            hit = None
            for fl, t in ((0, idx), (0x4000, idx[:, ::-1]), (0x8000, idx[::-1]), (0xC000, idx[::-1, ::-1])):
                key = t.tobytes()
                if key in ids:
                    hit = ids[key][0] | fl; break
            if hit is None:
                ids[idx.tobytes()] = (len(tiles), 0); hit = len(tiles); tiles.append(idx)
            m[i] = hit | (q << 10) | pri
        maps.append(m)
    print('  cells moved to another palette:', moved)
    return tiles, maps

def show(tiles, maps, pals, name):
    ims = [render(np.array(tiles), mp, dec_pal(pb))[:224, :, :3] for mp, pb in zip(maps, pals)]
    Image.fromarray(np.concatenate(ims, 1)).save(B / f'runs/wall_{name}.png')

X = B / 'assets-usf2/extra'; X.mkdir(parents=True, exist_ok=True)
inc = ['; generated by tools/mk_usf2_wall.py (USF2 c): Options / Backup switch records with the ULTRA wallpaper']
# ---- Options
o = rd(OPT, OPT_T + 3 * 2048 + 3 * 256)
ot = dec_tiles(o[:OPT_T]); omaps = [np.frombuffer(o[OPT_T + j * 2048:OPT_T + (j + 1) * 2048], '<u2') for j in range(3)]
opals_b = [o[OPT_T + 6144 + x * 256:OPT_T + 6144 + (x + 1) * 256] for x in range(3)]
pages, pals = [], []
for x in range(3):                                   # page x = map 2-x + palette x
    pal = pal5(opals_b[x])
    cells = page_cells(ot, omaps[2 - x], pal)
    if x < 2:
        cells = swap_page(cells, pal, f'options page {x}')
        cells, pal = repair(cells, pal, f'options page {x}')
    pages.append(cells); pals.append(pal)
opals_b = [p5b(p) for p in pals]
tiles, maps = encode(pages, pals)
print('options tiles', len(tiles), '(was', len(ot), ') max 1024')
assert len(tiles) <= 1024
tb = enc_tiles(np.array(tiles))
blob = tb + b''.join(maps[2 - j].astype('<u2').tobytes() for j in range(3)) + b''.join(opals_b)
(X / 'options_switch.bin').write_bytes(blob)
inc.append(f'.DEFINE U2_OPTSW_TILE_BYTES {len(tb)}')
inc.append(f'.DEFINE U2_OPTSW_BYTES {len(blob)}')
show(tiles, maps, opals_b, 'options')
# ---- Backup
bk = rd(BK, BK_T1 + BK_T2 + 6 * 2304)
groups = [(dec_tiles(bk[:BK_T1]), range(3)), (dec_tiles(bk[BK_T1:BK_T1 + BK_T2]), range(3, 6))]
parts, mp_all = [], []
for g, (gt, rng) in enumerate(groups):
    pages, pals, pbs = [], [], []
    for n in rng:
        base = BK_T1 + BK_T2 + n * 2304
        pal = pal5(bk[base + 2048:base + 2304])
        cells = swap_page(page_cells(gt, np.frombuffer(bk[base:base + 2048], '<u2'), pal), pal, f'backup page {n}')
        cells, pal = repair(cells, pal, f'backup page {n}')
        pages.append(cells); pals.append(pal); pbs.append(p5b(pal))
    tiles, maps = encode(pages, pals)
    lim = 1024 if g == 0 else 896                    # group B: VRAM $4000..$77FF (BG1 map at $7800)
    print(f'backup group {g} tiles', len(tiles), '(was', len(gt), ') max', lim)
    assert len(tiles) <= lim
    parts.append(enc_tiles(np.array(tiles)))
    mp_all += [(mp, pb) for mp, pb in zip(maps, pbs)]
    show(tiles, maps, pbs, f'backup{g}')
blob = parts[0] + parts[1] + b''.join(mp.astype('<u2').tobytes() + pb for mp, pb in mp_all)
(X / 'backup_switch.bin').write_bytes(blob)
inc.append(f'.DEFINE U2_BKSW_TILES {len(parts[0])}')
inc.append(f'.DEFINE U2_BKSW_RESULT_TILES {len(parts[1])}')
inc.append(f'.DEFINE U2_BKSW_BYTES {len(blob)}')
# ---- Win quote (front record 21, MSU $517A00: the SUPER wallpaper alone at the VS tone, palette 0; the quote text uses
# palette 6, PRESS START CGRAM 119): usf2 shows its VS screen's ULTRA wallpaper there -> vs_ultra's tiles + map, the
# record's palette block with palette 0 = vs_ultra's (palettes 1-7 kept). BG1 chars $0000-$1FFF (BG2 chars at $2000).
WQ, WQ_T = 0x517A00, 10112
wq = rd(WQ, WQ_T + 2304)
wqm = np.frombuffer(wq[WQ_T:WQ_T + 2048], '<u2')
assert set(((wqm >> 10) & 7).tolist()) <= {0, 3}
wpal = bytearray(wq[WQ_T + 2048:]); wpal[0:32] = u[ut + 2048:ut + 2048 + 32]
ublob = u[:ut] + u[ut:ut + 2048] + bytes(wpal)
assert ut // 32 <= 512
(X / 'winquote_ultra.bin').write_bytes(ublob)
inc.append(f'.DEFINE U2_WQBG_TILE_BYTES {ut}')
inc.append(f'.DEFINE U2_WQBG_BYTES {len(ublob)}')
Image.fromarray(np.concatenate([render(dec_tiles(wq[:WQ_T]), wqm, dec_pal(wq[WQ_T + 2048:]))[:224, :, :3],
                                render(dec_tiles(u[:ut]), np.frombuffer(u[ut:ut + 2048], '<u2'), dec_pal(bytes(wpal)))[:224, :, :3]], 1)).save(B / 'runs/wall_winquote.png')
# ---- Versus RESULT (front records 311 locked / 312 unlocked; the SUPER wallpaper at the VS tone + the result text):
# wallpaper pixels -> ULTRA, as above with the VS ladder one step BRIGHTER (12,6,16).. (checked: its colours); tiles must stay within the record's
# old count (BG1 chars up to the old end: VersusMode3LoadL / BG2 at $6000 share VRAM).
for nm, (ro, rt) in (('vsres_locked', (139502714, 15296)), ('vsres_unlocked', (139520512, 15360))):
    rb = rd(ro, rt + 2304); rpal = pal5(rb[rt + 2048:])
    rcells = page_cells(dec_tiles(rb[:rt]), np.frombuffer(rb[rt:rt + 2048], '<u2'), rpal)
    lad_r = [tuple(min(x + 1, 31) for x in c) for c in ladder_s]
    rcells = swap_page(rcells, rpal, nm, lad_r)
    rcells, rpal = repair(rcells, rpal, nm)
    tl, mp = encode([rcells], [rpal])
    print(nm, 'tiles', len(tl), '(was', rt // 32, ')')
    assert len(tl) <= rt // 32
    tb = enc_tiles(np.array(tl)); blob = tb + mp[0].astype('<u2').tobytes() + p5b(rpal)
    (X / f'{nm}.bin').write_bytes(blob)
    inc.append(f'.DEFINE U2_{nm.upper()}_TILE_BYTES {len(tb)}')
    inc.append(f'.DEFINE U2_{nm.upper()}_BYTES {len(blob)}')
    old_i = render(dec_tiles(rb[:rt]), np.frombuffer(rb[rt:rt + 2048], '<u2'), dec_pal(rb[rt + 2048:]))[:224, :, :3]
    new_i = render(np.array(tl), mp[0], dec_pal(p5b(rpal)))[:224, :, :3]
    lad8 = np.array([[c * 255 // 31 for c in col] for col in lad_r])
    lm = lambda im: (im[:, :, None, :] == lad8[None, None]).all(-1).any(-1)
    assert not ((old_i != new_i).any(-1) & ~lm(old_i)).any(), nm
    Image.fromarray(np.concatenate([old_i, new_i], 1)).save(B / f'runs/wall_{nm}.png')
(X / 'wall.inc').write_text('\n'.join(inc) + '\n')
print('\n'.join(inc))
# ---- verify: decode the new records; every changed pixel was a wallpaper pixel, the ULTRA ladder is where it was
def pages_of(blob, tbytes_list, layout):
    out = []
    for tl_off, tl_len, map_off, pal_off in layout:
        t = dec_tiles(blob[tl_off:tl_off + tl_len])
        out.append(render(t, np.frombuffer(blob[map_off:map_off + 2048], '<u2'), dec_pal(blob[pal_off:pal_off + 256]))[:224, :, :3])
    return out
def pal_lo(rgb8):
    return set(tuple(int(x) for x in c) for c in rgb8)
lad8 = np.array([[c * 255 // 31 for c in col] for col in menu_ladder])
def ladmask(img):
    return (img[:, :, None, :] == lad8[None, None]).all(-1).any(-1)
nb = (X / 'options_switch.bin').read_bytes(); n_t = len(nb) - 6912
lay_new = [(0, n_t, n_t + (2 - x) * 2048, n_t + 6144 + x * 256) for x in range(3)]
lay_old = [(0, OPT_T, OPT_T + (2 - x) * 2048, OPT_T + 6144 + x * 256) for x in range(3)]
pairs = list(zip(pages_of(o, None, lay_old), pages_of(nb, None, lay_new)))
bb = (X / 'backup_switch.bin').read_bytes(); D_ = {l.split()[1]: int(l.split()[2]) for l in inc if l.startswith('.DEFINE')}; a1 = D_['U2_BKSW_TILES']; a2 = D_['U2_BKSW_RESULT_TILES']
for n in range(6):
    to, tl = (0, BK_T1) if n < 3 else (BK_T1, BK_T2)
    no, nl = (0, a1) if n < 3 else (a1, a2)
    old = pages_of(bk, None, [(to, tl, BK_T1 + BK_T2 + n * 2304, BK_T1 + BK_T2 + n * 2304 + 2048)])[0]
    new = pages_of(bb, None, [(no, nl, a1 + a2 + n * 2304, a1 + a2 + n * 2304 + 2048)])[0]
    pairs.append((old, new))
for k, (old, new) in enumerate(pairs):
    ch = (old != new).any(-1); lo = ladmask(old)
    assert not (ch & ~lo).any(), ('non-wallpaper pixel changed', k)
    assert (ladmask(new) == lo).all(), ('wallpaper area changed', k)
    if k == 2:
        assert not ch.any()
print('verify OK: 9 pages, only wallpaper pixels changed (screen adjust identical)')
