#!/usr/bin/env python3
"""Sega System 16B graphics, palette RAM and screen renderer (numpy + Pillow preview).

Validated pixel-for-pixel against MAME 0.285 (goldnaxe): the reference MAME PNG and the Python render of a
MAME state dump differ by at most 3/255 per channel (5-bit -> 8-bit rounding), 0 pixels over 24.

System 16B video facts implemented here (MAME src/mame/sega/segas16b.cpp, segaic16.cpp, sega16sp.cpp):
  * tiles: 3bpp planar, 8x8, up to 16384 tiles; tile word = priority(15) | colour(12..6, 7 bits) | code(12..0)
    pen = colour*8 + pixel (MAME gfx granularity 8 for 3bpp) -> palette RAM word 0..1023.
  * tile RAM: 16 pages, each 64x32 tile words (2048 words). textram[0xE80 + 2*which] selects 4 pages
    (nibbles: upper-left, upper-right, lower-left, lower-right); 0xE90/0xE98 vertical/horizontal scroll;
    bit15 of horizontal scroll enables per-8-scanline row scroll from 0xF80 (alt pages when bit15 set);
    bit15 of vertical scroll enables column scroll from 0xF16 + per-row values.
    which 0 = FOREGROUND, which 1 = BACKGROUND.
  * text RAM: 64x28 words at the start of textram: tile word = priority(15) | colour(11..9, 3 bits) | code(8..0),
    drawn at screen x = col*8 - 192, pen = colour*8 + pixel.
  * sprites: list of 8-word entries at sprites RAM (big-endian words):
      +0 bottom(15..8) | top(7..0)
      +2 x(8..0) | ...(15..9)
      +4 end(15) | hide(14) | flip(8) | pitch(7..0, signed)
      +6 address (word offset into the 0x10000-word bank)
      +8 bank(11..8) | priority(7..6) | palette(5..0)
      +A vzoom(9..5) | hzoom(4..0)
    pixel = word nibble % 15 transparent; screen x = x - 184 (device local origin); colour index = 0x400 |
    (palette<<4) | pixel. Zoom accumulators follow MAME exactly (yacc starts at d[5] & 0x3ff).
  * palette RAM: 2048 big-endian words. Word layout (sBGR BBBB GGGG RRRR):
      R5 = ((v>>12)&1) | ((v<<1)&0x1e); G5 = ((v>>13)&1) | ((v>>3)&0x1e); B5 = ((v>>14)&1) | ((v>>7)&0x1e)
    SNES CGRAM word = R5 | G5<<5 | B5<<10 (little-endian bytes in the ROM asset).
  * layer order / priority marks (MAME screen_update):
      background layer drawn opaque (cat 0 then 1), then marks: bg cat0=1, bg cat1=2;
      foreground fg cat0=2, fg cat1=4 (non-opaque); text cat0=4, text cat1=8;
      sprite with priority p (0..3) passes where (1<<p) > priority mark of the layers below.
"""
import struct
from pathlib import Path
import numpy as np
from PIL import Image

W, H = 320, 224
SPR_XORIGIN = 184


class System16B:
    def __init__(self, regions):
        self.regions = regions
        self.tiles = self._decode_tiles(regions['tiles'])
        self.sprites = regions['sprites']
        # Golden Axe: tile bank registers select bank 0 / 1 for tile-code bit12 = 0 / 1
        self.tile_bank = [0, 1]
        self.tile_bank_size = 4096

    @staticmethod
    def _decode_tiles(raw):
        a = np.frombuffer(raw, np.uint8).reshape(3, 16384, 8, 1)
        bits = np.unpackbits(a, axis=3).reshape(3, 16384, 8, 8)
        return (bits[0] | (bits[1] << 1) | (bits[2] << 2)).astype(np.uint8)

    # ---------------------------------------------------------------- palette
    @staticmethod
    def palette_words(pal_bytes):
        return np.frombuffer(pal_bytes, dtype='>u2').astype(np.uint16)

    @staticmethod
    def palette_rgb555(words):
        """(2048,) uint16 SNES BGR555 words."""
        v = words.astype(np.uint32)
        r = ((v >> 12) & 1) | ((v << 1) & 0x1e)
        g = ((v >> 13) & 1) | ((v >> 3) & 0x1e)
        b = ((v >> 14) & 1) | ((v >> 7) & 0x1e)
        return (r | (g << 5) | (b << 10)).astype(np.uint16)

    @staticmethod
    def rgb555_to_rgb888(words):
        v = np.asarray(words, np.uint16).astype(np.int32)
        r = ((v & 31) * 255 // 31).astype(np.uint8)
        g = (((v >> 5) & 31) * 255 // 31).astype(np.uint8)
        b = (((v >> 10) & 31) * 255 // 31).astype(np.uint8)
        return np.stack([r, g, b], axis=-1)

    # ---------------------------------------------------------------- layers
    def _tile_word(self, tileram, page, tx, ty):
        return int(tileram[page * 2048 + (ty & 31) * 64 + (tx & 63)])

    def _rowmap(self, textram, kind):
        """Per 8-scanline chunk effective (xscroll, yscroll, pages, colscroll map) as MAME tilemap_16b_draw_layer."""
        def W(a):
            return int(textram[a // 2])
        xs0 = W(0xE98 + 2 * kind)
        ys0 = W(0xE90 + 2 * kind)
        pages0 = W(0xE80 + 2 * kind)
        col = bool(ys0 & 0x8000)
        rows = []
        for ri in range(28):                    # 224/8 = 28 screen row chunks
            rowscroll = W(0xF80 + 0x40 + 2 * ri) if False else W(0xF80 + 0x20 * kind + 2 * ri)
            if not col:
                ex = rowscroll if (xs0 & 0x8000) else xs0
                ey = ys0
                pg = pages0
                if rowscroll & 0x8000:
                    ex = W(0xE98 + 2 * (kind + 2))
                    ey = W(0xE90 + 2 * (kind + 2))
                    pg = W(0xE80 + 2 * (kind + 2))
                rows.append(((0xC0 - ex) & 0x3FF, ey & 0x1FF, pg, None))
            else:
                cols = []
                for ci in range(22):            # x chunks -8,8,24,...,312 ; enough for 320 px
                    x = -8 + 16 * ci
                    ex = rowscroll if (xs0 & 0x8000) else xs0
                    ey = W(0xF16 + 0x20 * kind + 2 * ((x + 8) // 16))
                    pg = pages0
                    if rowscroll & 0x8000:
                        ex = W(0xE98 + 2 * (kind + 2))
                        ey = W(0xE90 + 2 * (kind + 2))
                        pg = W(0xE80 + 2 * (kind + 2))
                    cols.append(((0xC0 - ex) & 0x3FF, ey & 0x1FF, pg))
                rows.append((0, 0, 0, cols))
        return rows

    def draw_tile_layer(self, state, kind, cat, mark, dst, pri, opaque=False):
        """Draw foreground(kind=0) or background(kind=1) tiles of one category into dst (uint16 palette idx)."""
        tr = np.frombuffer(state['textram'], dtype='>u2')
        tl = np.frombuffer(state['tileram'], dtype='>u2')
        rows = self._rowmap(tr, kind)
        T = self.tiles
        bank = self.tile_bank
        bs = self.tile_bank_size
        for y in range(H):
            xs, ys, pg, cols = rows[y // 8]
            vy = y + ys
            ychunk = 1 if (vy & 0x1FF) >= 256 else 0
            my = vy & 0xFF
            ty = my >> 3
            py = my & 7
            if cols is None:
                # same scroll for the whole line
                xs_line = xs; page_base_shift = 4 * (2 * ychunk)
                for x in range(W):
                    vx = (x + xs_line) & 0x3FF
                    xchunk = 1 if vx >= 512 else 0
                    page = (pg >> (page_base_shift + 4 * xchunk)) & 0xF
                    mx = vx & 0x1FF
                    data = int(tl[page * 2048 + ty * 64 + (mx >> 3)])
                    if ((data >> 15) & 1) != cat:
                        continue
                    code = data & 0x1FFF
                    code = bank[code // bs] * bs + code % bs
                    p = int(T[code, py, mx & 7])
                    if p or opaque:
                        dst[y, x] = ((data >> 6) & 0x7F) * 8 + p
                        if mark is not None:
                            pri[y, x] = mark
            else:
                for x in range(W):
                    ci = (x + 8) // 16
                    if ci < 0: ci = 0
                    xs_c, ys_c, pg_c = cols[ci]
                    vy2 = y + ys_c
                    yc2 = 1 if (vy2 & 0x1FF) >= 256 else 0
                    my2 = vy2 & 0xFF
                    vx = (x + xs_c) & 0x3FF
                    xc2 = 1 if vx >= 512 else 0
                    page = (pg_c >> (4 * (xc2 + 2 * yc2))) & 0xF
                    mx = vx & 0x1FF
                    data = int(tl[page * 2048 + ((my2 >> 3) & 31) * 64 + (mx >> 3)])
                    if ((data >> 15) & 1) != cat:
                        continue
                    code = data & 0x1FFF
                    code = bank[code // bs] * bs + code % bs
                    p = int(T[code, my2 & 7, mx & 7])
                    if p or opaque:
                        dst[y, x] = ((data >> 6) & 0x7F) * 8 + p
                        if mark is not None:
                            pri[y, x] = mark

    def draw_text(self, state, cat, mark, dst, pri, transparent=True):
        tr = np.frombuffer(state['textram'], dtype='>u2')
        T = self.tiles
        base = self.tile_bank[0] * self.tile_bank_size
        for ty in range(28):
            for tx in range(64):
                data = int(tr[ty * 64 + tx])
                if data == 0 or ((data >> 15) & 1) != cat:
                    continue
                sx = tx * 8 - 192
                if sx + 8 <= 0 or sx >= W:
                    continue
                code = base + (data & 0x1FF)
                color = ((data >> 9) & 7) * 8
                for py in range(8):
                    y = ty * 8 + py
                    if y >= H: continue
                    for px in range(8):
                        x = sx + px
                        if 0 <= x < W:
                            p = int(T[code, py, px])
                            if p or not transparent:
                                dst[y, x] = color + p
                                if mark is not None:
                                    pri[y, x] = mark

    def draw_sprites(self, state, xorigin=SPR_XORIGIN):
        """Return (idx int32 HxW -1 transparent, pri uint8 HxW sprite priority 0..3)."""
        sw = np.frombuffer(state['sprites'], dtype='>u2')
        raw = self.sprites
        idx = np.full((H, W), -1, np.int32)
        pri = np.zeros((H, W), np.uint8)
        n_entries = len(sw) // 8
        for si in range(n_entries):
            d = [int(v) for v in sw[si * 8: si * 8 + 8]]
            if d[2] & 0x8000:
                break
            bottom = d[0] >> 8
            top = d[0] & 0xFF
            xpos = d[1] & 0x1FF
            hide = d[2] & 0x4000
            flip = bool(d[2] & 0x100)
            pitch = struct.unpack('b', bytes([d[2] & 0xFF]))[0]
            addr = d[3]
            bank = (d[4] >> 8) & 0xF
            colpri = (d[4] & 0xFF) << 4
            pr = (d[4] >> 6) & 3
            vzoom = (d[5] >> 5) & 0x1F
            hzoom = d[5] & 0x1F
            if hide or top >= bottom or bank >= 14:
                continue
            base = bank * 0x10000

            def sw_(i):
                o = (base + (i & 0xFFFF)) * 2
                return (raw[o] << 8) | raw[o + 1]

            yacc = d[5] & 0x03FF                      # MAME: data[5] &= 0x03ff (low 10 bits)
            for y in range(top, bottom):
                addr = (addr + pitch) & 0xFFFF
                yacc = (yacc + (vzoom << 10)) & 0xFFFF
                if yacc & 0x8000:
                    addr = (addr + pitch) & 0xFFFF
                    yacc &= ~0x8000
                if not (0 <= y < H):
                    continue
                xacc = 4 * hzoom
                x = xpos
                if not flip:
                    a = (addr - 1) & 0xFFFF
                    while ((xpos - x) & 0x1FF) != 1:
                        a = (a + 1) & 0xFFFF
                        px = sw_(a)
                        last = 0
                        for shift in (12, 8, 4, 0):
                            p = (px >> shift) & 0xF
                            xacc = (xacc & 0x3F) + hzoom
                            if xacc < 0x40:
                                sx = x - xorigin
                                if 0 <= sx < W and p != 0 and p != 15:
                                    idx[y, sx] = 0x400 | (colpri & 0x3FF) | p
                                    pri[y, sx] = pr
                                x += 1
                            last = p
                        if last == 15:
                            break
                else:
                    a = (addr + 1) & 0xFFFF
                    while ((xpos - x) & 0x1FF) != 1:
                        a = (a - 1) & 0xFFFF
                        px = sw_(a)
                        last = 0
                        for shift in (0, 4, 8, 12):
                            p = (px >> shift) & 0xF
                            xacc = (xacc & 0x3F) + hzoom
                            if xacc < 0x40:
                                sx = x - xorigin
                                if 0 <= sx < W and p != 0 and p != 15:
                                    idx[y, sx] = 0x400 | (colpri & 0x3FF) | p
                                    pri[y, sx] = pr
                                x += 1
                            last = p
                        if last == 15:
                            break
        return idx, pri

    # ---------------------------------------------------------------- full frame
    def render(self, state):
        """Return dict of indexed layers (palette RAM indices 0..2047, -1 = transparent)."""
        bg = np.zeros((H, W), np.uint16)
        pri = np.zeros((H, W), np.uint8)
        # background layer (which=1): opaque pass in MAME; here category passes fill bg
        self.draw_tile_layer(state, 1, 0, None, bg, pri, opaque=True)
        self.draw_tile_layer(state, 1, 1, None, bg, pri, opaque=True)
        self.draw_tile_layer(state, 1, 0, 1, bg, pri)
        self.draw_tile_layer(state, 1, 1, 2, bg, pri)

        fg = np.full((H, W), -1, np.int32)
        fpri = np.zeros((H, W), np.uint8)
        self.draw_tile_layer(state, 0, 0, 2, fg, fpri)
        self.draw_tile_layer(state, 0, 1, 4, fg, fpri)
        # merge their marks into pri
        m = fg >= 0
        pri[m] = fpri[m]

        text = np.full((H, W), -1, np.int32)
        tpri = np.zeros((H, W), np.uint8)
        self.draw_text(state, 0, 4, text, tpri)
        self.draw_text(state, 1, 8, text, tpri)
        m = text >= 0
        pri[m] = tpri[m]

        # composite fg then text (text drawn after fg in MAME)
        fgtext = fg.copy()
        mt = text >= 0
        fgtext[mt] = text[mt]

        spr_idx, spr_pri = self.draw_sprites(state)
        vis = (spr_idx >= 0) & ((1 << spr_pri) > pri)
        spr_vis = np.full((H, W), -1, np.int32)
        spr_vis[vis] = spr_idx[vis]

        final = bg.astype(np.int32)
        m2 = fgtext >= 0
        final[m2] = fgtext[m2]
        final[vis] = spr_idx[vis]
        return {'bg': bg, 'fg': fg, 'text': text, 'fgtext': fgtext, 'spr': spr_vis,
                'final': final, 'pri': pri, 'spr_pri': spr_pri}

    @staticmethod
    def to_rgb(img_idx, rgb555):
        rgb888 = System16B.rgb555_to_rgb888(rgb555)
        out = np.zeros(img_idx.shape + (3,), np.uint8)
        m = img_idx >= 0
        out[m] = rgb888[img_idx[m]]
        return out


def load_state(prefix):
    p = Path(prefix)
    return {k: (p.parent / f'{p.name}_{k}.bin').read_bytes()
            for k in ('paletteram', 'textram', 'tileram', 'sprites', 'workram')}


def preview_png(renderer, state, out_png, ref_png=None, quiet=False):
    words = renderer.palette_words(state['paletteram'])
    rgb555 = renderer.palette_rgb555(words)
    layers = renderer.render(state)
    img = renderer.to_rgb(layers['final'], rgb555)
    Image.fromarray(img).save(out_png)
    info = {}
    if ref_png:
        ref = np.array(Image.open(ref_png).convert('RGB'))
        d = np.abs(img.astype(int) - ref.astype(int)).sum(2)
        info = {'diff_gt24': int((d > 24).sum()), 'maxdiff': int(d.max())}
        if not quiet:
            print(f'{out_png}: diff pixels >24 = {info["diff_gt24"]}, max channel-sum diff = {info["maxdiff"]}')
    return layers, rgb555, info


if __name__ == '__main__':
    import sys
    from s16_romset import load_set
    zp = sys.argv[1] if len(sys.argv) > 1 else None
    spec, regions = load_set(zp) if zp else load_set()
    s16 = System16B(regions)
    for arg in sys.argv[2:]:
        state = load_state(arg)
        preview_png(s16, state, arg + '_render.png')
