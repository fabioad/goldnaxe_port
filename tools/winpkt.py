"""decode a select / VS / win portrait packet (mk_select_native.packet format, 8578 B) to RGBA 256 x 224."""
import struct
import numpy as np
from snesgfx import dec_tiles
def decode(b):
    gfx = dec_tiles(b[:8192]); words = np.frombuffer(b[8192:8320], '<u2').reshape(4, 16)
    cnt = struct.unpack_from('<H', b, 8320)[0]; d = b[8322:8322 + 4 * cnt]
    c5 = np.stack([words & 31, words >> 5 & 31, words >> 10 & 31], -1); col = ((c5 << 3) | (c5 >> 2)).astype(np.uint8)
    img = np.zeros((224, 256, 4), np.uint8)
    for i in range(cnt):
        x, y, t, at = d[4 * i:4 * i + 4]; y = (y + 1) & 255; pal = (at >> 1) & 3; big = at & 0x10
        for dy in range(2 if big else 1):
            for dx in range(2 if big else 1):
                tl = gfx[t + dy * 16 + dx]; yy, xx = y + dy * 8, x + dx * 8
                if yy + 8 > 224 or xx + 8 > 256: continue
                m = tl > 0
                img[yy:yy + 8, xx:xx + 8, :3][m] = col[pal][tl][m]; img[yy:yy + 8, xx:xx + 8, 3][m] = 255
    return img, cnt
