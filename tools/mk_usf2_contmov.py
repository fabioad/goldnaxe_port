#!/usr/bin/env python3
"""(USF2 c) the Continue / Game Over movies (FmvPlay ids 1..17 Continue, 18..34 Game Over; v44 media) with usf2's
scrolling ULTRA wallpaper in place of the PS1 "SUPER" one (usf2's own Continue screen = the same layout over its
ULTRA wallpaper: harness runs/u2/c_u_lose, c_u_cont1).

Facts (checked on the v44 movies, tools/fmvfmt.py reads the SFTM-FMV blocks):
- every record = 8 x 15-colour palettes + 32 x 26 map + 4bpp tiles, 256 x 208 (PS1 384 x 224 NEAREST-squeezed);
- the wallpaper pixels are the VS ladder (11,5,15) .. (17,5,25) (+ a per-frame offset t: Game Over frames are
  +1, its fade subtracts; in some movies the encoder moved a shade by 1 step: matched within 1 per channel); the
  foreground (portrait, countdown, captions) uses other colours;
- the wallpaper moves 6 lines down and 4 columns left every movie frame in Continue frames 0..299, then stands (the
  red flash 300-303, the rest and all Game Over frames); identical in all 17 slots.
- CONTPAL reserved CGRAM entries (CpDir pos tables in the ROM) carry the portrait: never used for wallpaper here.
Method per frame: t from the bottom band (wallpaper only); wallpaper pixels = colour in clamp(ladder + t); usf2's
ULTRA texture (scroll3 capture runs/u2/vs8, 256 x 128 native period, classes = the same 7-step ladder) rendered at
the frame's scroll position (native 1.5 px/tick both axes as measured: 6.5 lines / 6 columns per frame), squeezed
like the movie (384 x 224 -> 256 x 208 NEAREST); new pixel = the frame's own ladder colour of the ULTRA class; per
cell the record's palette is kept when it holds the needed colours (non-reserved entries), else another palette of
the frame that holds all of the cell's colours, else the nearest colour. Palettes, frame count, timing unchanged.
Out: big/assets-usf2/contmov/m<id>.bin (one FMV block each) + stats.json; usage: python3 -I mk_usf2_contmov.py [ids]"""
import json, re, struct, sys
from multiprocessing import get_context
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, str(Path(__file__).resolve().parent))
from fmvfmt import read_block, cells, pal5, encode_record, write_block
B = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front'); M = B / 'media/ssf2t_snes_port.msu'
TREE = B / 'merged-c'; OUT = B / 'assets-usf2/contmov'
LAD = np.array([(11, 5, 15), (11, 5, 17), (13, 5, 17), (15, 5, 19), (17, 5, 21), (17, 5, 23), (17, 5, 25)])
MOVING = 300                     # Continue frames 0..299 scroll; 300.. and Game Over stand at frame 300's position
V = (-6.5, 6.0)                  # native (rows, cols) texture offset per movie frame (content moves down / left)
O0 = (91.0, 98.0)                # start offset (usf2's at its first captured Continue frame)

def offsets():
    txt = (TREE / 'src/snesport/front.inc').read_text().split('FmvBlockOffsets:')[1]
    return [int(x) for x in re.findall(r'\.DD (\d+)', txt.split('.DEFINE')[0])]

def reserved():
    """FmvPlay id -> set of reserved palette byte offsets (CONTPAL CpDir, read from the v44-equal OFF ROM layout)."""
    rom = (B / 'cwork/off_base.sfc').read_bytes()
    txt = (TREE / 'data/contpal_tables.inc').read_text()
    out = {}
    for vals, i in re.findall(r'\.DB ([^;]+);\s*id (\d+)', txt):
        by = [int(x.strip().strip('$'), 16) for x in vals.split(',')]
        pos = by[0] | by[1] << 8 | by[2] << 16; R = by[12] | by[13] << 8
        if R == 0:
            out[int(i)] = set(); continue
        bank = pos >> 16
        o = (0x400000 if bank < 0xC0 else 0) + ((bank & 0x3F) << 16) + (pos & 0xFFFF)
        ws = struct.unpack_from('<%dH' % R, rom, o)
        assert all(w % 2 == 0 and 64 <= w < 256 for w in ws)
        out[int(i)] = set(w // 2 for w in ws)            # CGRAM entries 32..127
    return out

def ultra_texture():
    a = np.array(Image.open(B / 'runs/u2/vs8/f03151.png').convert('RGB')).astype(np.int32)
    T = a[:128, :256]
    cols = sorted(set(map(tuple, T.reshape(-1, 3).tolist())))
    assert len(cols) == 7
    k = T[..., 0] * 65536 + T[..., 1] * 256 + T[..., 2]
    cls = np.zeros(k.shape, np.int32)
    for i, c in enumerate(cols):
        cls[k == c[0] * 65536 + c[1] * 256 + c[2]] = i
    return cls

UT = ultra_texture()
YS = np.floor((np.arange(208) + 0.5) * 224 / 208).astype(int)
XS = np.floor((np.arange(256) + 0.5) * 384 / 256).astype(int)

def ultra_frame(k):
    n = min(k, MOVING)
    oy = int(np.floor(O0[0] + V[0] * n)) % 128; ox = int(np.floor(O0[1] + V[1] * n)) % 256
    return UT[(oy + YS[:, None]) % 128, (ox + XS[None, :]) % 256]

def key(c):
    return c[..., 0] * 1024 + c[..., 1] * 32 + c[..., 2]

def do_frame(rec, k, res):
    px, pn = cells(rec); P = pal5(rec['pal'])
    img = P[pn[:, :, None, None].astype(np.int32) * 16 + px].transpose(0, 2, 1, 3, 4).reshape(208, 256, 3)
    band = img[150:208, 120:256].reshape(-1, 3)
    c, n = np.unique(band, axis=0, return_counts=True)
    def near_lad(a, W):                          # within 1 step per channel of a ladder colour (the encoder's
        return (np.abs(a[..., None, :] - W).max(-1) <= 1).any(-1)   # k-means moved some by 1 in some movies)
    best = None                                  # t: the offset that puts most of the band on the ladder
    for ci in np.argsort(-n)[:3]:
        for li in range(7):
            tt = c[ci] - LAD[li]; Wt = np.clip(LAD + tt, 0, 31)
            sc = near_lad(band, Wt).mean() + 0.01 * len(set(key(band).tolist()) & set(key(Wt).tolist()))
            if best is None or sc > best[0]:
                best = (sc, tt)
    t = best[1]
    W = np.clip(LAD + t, 0, 31); wk = key(W)
    bn = near_lad(band, W)
    if bn.mean() < 0.9 or len(set(key(band).tolist()) & set(wk.tolist())) < 3:
        return None, dict(skip=1)                    # no wallpaper (the red flash)
    kimg = key(img)
    # reserved pixels (portrait) never change
    entry = (pn[:, :, None, None].astype(np.int32) * 16 + px).transpose(0, 2, 1, 3).reshape(208, 256)
    resv = np.isin(entry, list(res))
    mask = near_lad(img, W) & ~resv
    U = ultra_frame(k)
    new = img.copy(); new[mask] = W[U[mask]]
    # per cell: indices
    npx = px.copy(); npn = pn.copy(); near = 0; moved = 0
    Pk = key(P)
    free = [[j for j in range(16) if (q * 16 + j) not in res] for q in range(8)]
    for cy in range(26):
        for cx in range(32):
            m = mask[cy * 8:cy * 8 + 8, cx * 8:cx * 8 + 8]
            if not m.any():
                continue
            p = int(pn[cy, cx]); cell = new[cy * 8:cy * 8 + 8, cx * 8:cx * 8 + 8]; ck = key(cell)
            keep = ~m
            usesres = resv[cy * 8:cy * 8 + 8, cx * 8:cx * 8 + 8].any()
            need = set(ck[m].tolist())
            def has(q, cols):
                ks = set(Pk[q * 16 + j] for j in free[q])
                return cols <= ks
            q = p
            if not has(p, need):
                if not usesres:
                    allc = set(ck.reshape(-1).tolist())
                    for q2 in range(8):
                        if has(q2, allc):
                            q = q2; break
            if q != p:
                moved += 1
                lut = {}
                for j in free[q][::-1]:
                    lut[Pk[q * 16 + j]] = j
                npx[cy, cx] = np.vectorize(lut.get)(ck).astype(np.uint8); npn[cy, cx] = q
                continue
            lut = {}
            for j in free[p][::-1]:
                lut[Pk[p * 16 + j]] = j
            out = px[cy, cx].copy()
            ys, xs = np.nonzero(m)
            for y, x in zip(ys, xs):
                kk = int(ck[y, x])
                if kk in lut:
                    out[y, x] = lut[kk]
                else:
                    d = ((P[p * 16 + np.array(free[p])] - cell[y, x]) ** 2).sum(1)
                    out[y, x] = free[p][int(d.argmin())]; near += 1
            npx[cy, cx] = out
    return (npx, npn), dict(px=int(mask.sum()), near=near, moved=moved)

def movie(mid):
    f = open(M, 'rb'); blk = read_block(f, offsets()[mid]); res = RES[mid]
    recs, st = [], dict(id=mid, name=blk['name'].decode(), frames=blk['nfr'], skip=0, px=0, near=0, moved=0, tiles_over=0)
    first = mid >= 18                             # Game Over: stands at the Continue's final position
    for k, rec in enumerate(blk['recs']):
        r, s = do_frame(rec, MOVING if first else k, res)
        for a in ('skip', 'px', 'near', 'moved'):
            st[a] += s.get(a, 0)
        if r is None:
            recs.append(rec['hdr'] + rec['pal'] + rec['map'].astype('<u2').tobytes() + __import__('snesgfx').enc_tiles(rec['tiles']))
            continue
        b = encode_record(rec, *r)
        nt = struct.unpack_from('<H', b, 2)[0]; ot = len(rec['tiles'])
        if nt < ot:                                # keep the record's size (and the stream profile) as encoded
            b = b + bytes(32 * (ot - nt))
            hdr = bytearray(b[:32]); struct.pack_into('<HH', hdr, 2, ot, 1664 + 32 * ot); b = bytes(hdr) + b[32:]
        elif nt > ot:
            st['tiles_over'] += 1
        assert struct.unpack_from('<H', b, 2)[0] <= 832
        recs.append(b)
    data = write_block(blk, recs)
    OUT.mkdir(parents=True, exist_ok=True)
    (OUT / f'm{mid:02d}.bin').write_bytes(data)
    st['bytes'] = len(data); st['maxrec'] = max(len(r) for r in recs)
    print(st, flush=True)
    return st

RES = reserved()
if __name__ == '__main__':
    ids = [int(x) for x in sys.argv[1:]] or list(range(1, 35))
    with get_context('fork').Pool(6) as pool:
        stats = pool.map(movie, ids)
    old = {}
    p = OUT / 'stats.json'
    if p.exists():
        old = {s['id']: s for s in json.loads(p.read_text())}
    for s in stats:
        old[s['id']] = s
    p.write_text(json.dumps([old[k] for k in sorted(old)], indent=1))
