"""SNES tile / map / palette helpers for the USF2 front-end tools (python3 -I; numpy + PIL)."""
import numpy as np
from PIL import Image

def dec_tiles(b, bpp=4):
    n = len(b) // (8 * bpp)
    a = np.frombuffer(b[:n * 8 * bpp], np.uint8).reshape(n, bpp // 2, 8, 2)
    out = np.zeros((n, 8, 8), np.uint8)
    for p in range(bpp // 2):
        for q in range(2):
            plane = a[:, p, :, q]
            bits = np.unpackbits(plane[:, :, None], axis=2)
            out |= (bits << (p * 2 + q)).astype(np.uint8)
    return out

def enc_tiles(t, bpp=4):
    t = np.asarray(t, np.uint8)
    out = bytearray()
    for tile in t:
        for p in range(bpp // 2):
            for y in range(8):
                for q in range(2):
                    v = 0
                    for x in range(8):
                        v = (v << 1) | ((tile[y, x] >> (p * 2 + q)) & 1)
                    out.append(v)
    return bytes(out)

def dec_pal(b):
    v = np.frombuffer(b, '<u2')
    r = (v & 31); g = (v >> 5) & 31; bl = (v >> 10) & 31
    return np.stack([r, g, bl], 1).astype(np.uint16) * 255 // 31

def enc_pal(rgb):
    rgb = np.asarray(rgb, np.int32)
    q = np.clip((rgb * 31 + 127) // 255, 0, 31)
    return (q[:, 0] | (q[:, 1] << 5) | (q[:, 2] << 10)).astype('<u2').tobytes()

def render(tiles, mapw, pal, cols=32, rows=28, tile_base=0, bpp=4, transparent=False):
    """tiles: (n,8,8) indices; mapw: uint16 array (32*32); pal: (N,3) colours (index = palette*16+pixel for 4bpp)."""
    ppal = 1 << bpp
    img = np.zeros((rows * 8, cols * 8, 4), np.uint8)
    for ty in range(rows):
        for tx in range(cols):
            w = int(mapw[ty * 32 + tx])
            t = (w & 0x3FF) - tile_base
            if t < 0 or t >= len(tiles):
                continue
            tl = tiles[t]
            if w & 0x4000: tl = tl[:, ::-1]
            if w & 0x8000: tl = tl[::-1, :]
            pn = (w >> 10) & 7
            idx = tl.astype(np.int32) + pn * ppal
            rgb = pal[np.minimum(idx, len(pal) - 1)]
            a = np.where(tl > 0, 255, 0 if transparent else 255)
            img[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8, :3] = rgb
            img[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8, 3] = a
    return img
