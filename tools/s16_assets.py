#!/usr/bin/env python3
"""Convert a captured Sega System 16B video state into a SNES Mode 1 screen package.

Input: a System16B renderer + a state dict (paletteram/textram/tileram/sprites/...), 320x224 System 16 frame.
Output: a self-contained SNES package binary (<= 32 KiB, one LoROM bank):

  header 32 bytes (little-endian):
    +0  'S6' magic   +2 u16 version (1)   +4 u16 bg1_tiles  +6 u16 bg2_tiles  +8 u16 obj_tiles
    +10 u16 n_oam    +12 u16 bg1_chr_off  +14 u16 bg2_chr_off +16 u16 obj_chr_off
    +18 u16 bg1_map_off +20 u16 bg2_map_off +22 u16 oam_off +24 u16 pal_off +26 u16 total_len
    +28 u16 reserved
  pal       512 bytes = 256 SNES BGR555 words (0..127 BG palettes 0..7, 128..255 OBJ palettes 0..7)
  bg1_chr   bg1_tiles * 32 bytes (SNES 4bpp 8x8 tiles)
  bg2_chr   bg2_tiles * 32 bytes
  obj_chr   obj_tiles * 32 bytes
  bg1_map   2048 bytes (32x32 SNES BG map words, priority 0)
  bg2_map   2048 bytes (32x32 SNES BG map words, priority 1 -> above BG1)
  oam       544 bytes (128 OAM entries + 32-byte high table)

Conversion: the 320x224 System 16 layers are resampled horizontally 320->256 (nearest, full screen kept),
8x8-pixel blocks are re-tiled into SNES 4bpp tiles, and colours are packed into the SNES palette budget:
8 BG subpalettes x 15 colours shared by BG1+BG2 and 8 OBJ subpalettes x 15 colours for the sprite layer.
"""
import struct
import sys
from pathlib import Path
import numpy as np
from PIL import Image

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import snesgfx  # noqa: E402

VIEW_W, VIEW_H = 256, 224
TILE_COLS, TILE_ROWS = 32, 28
HDR_FMT = '<2sHHHHHHHHHHHHHH2x'
HDR_SIZE = 32
PKG_BANK = 0x7F00   # usable bytes per LoROM bank (WLA-DX cannot fill the last 256 bytes of a 32 KiB bank)


def resample_x(a, src_w=320, dst_w=VIEW_W):
    idx = ((2 * np.arange(dst_w, dtype=np.int64) + 1) * src_w) // (2 * dst_w)
    return a[:, np.clip(idx, 0, src_w - 1)]


class PaletteBins:
    """Up to 8 SNES 16-colour subpalettes (pen 0 reserved transparent), 15 colours each."""
    def __init__(self, max_bins=8, max_colors=15):
        self.bins = []            # list of dict {colour:int -> pen 1..15}
        self.max_bins = max_bins
        self.max_colors = max_colors
        self.remapped = 0

    def assign(self, colours):
        """Assign a set of colours to a bin; returns (bin_index, {colour: pen})."""
        colours = list(dict.fromkeys(colours))
        if not colours:
            return 0, {}
        best = None
        for bi, b in enumerate(self.bins):
            missing = [c for c in colours if c not in b]
            if len(b) + len(missing) <= self.max_colors:
                score = (len(colours) - len(missing), -len(b))
                if best is None or score > best[0]:
                    best = (score, bi)
        if best is not None:
            bi = best[1]
        elif len(self.bins) < self.max_bins:
            self.bins.append({})
            bi = len(self.bins) - 1
        else:
            # No subpalette can hold every colour: pick the cheapest bin and merge nearest colours.
            def dist(a, b):
                ar, ag, ab = a & 31, (a >> 5) & 31, (a >> 10) & 31
                br, bg, bb = b & 31, (b >> 5) & 31, (b >> 10) & 31
                return (ar - br) ** 2 + (ag - bg) ** 2 + (ab - bb) ** 2
            bestcost = None
            bi = 0
            for i, b in enumerate(self.bins):
                cost = 0
                for c in colours:
                    if c not in b:
                        cost += min(dist(c, e) for e in b)
                if bestcost is None or cost < bestcost:
                    bestcost, bi = cost, i
        b = self.bins[bi]
        out = {}
        for c in colours:
            if c in b:
                out[c] = b[c]
            else:
                # try to add if there is room and it was not a full fallback bin
                if len(b) < self.max_colors:
                    pen = len(b) + 1
                    b[c] = pen
                    out[c] = pen
                else:
                    # nearest existing colour in the bin (never pen 0)
                    def dist(a, e):
                        ar, ag, ab = a & 31, (a >> 5) & 31, (a >> 10) & 31
                        er, eg, eb = e & 31, (e >> 5) & 31, (e >> 10) & 31
                        return (ar - er) ** 2 + (ag - eg) ** 2 + (ab - eb) ** 2
                    e = min(b, key=lambda e: dist(c, e))
                    out[c] = b[e]
                    self.remapped += 1
        return bi, out


def blocks_of(color_layer, transparent):
    """Yield (tx,ty,list of unique colours in the 8x8 block)."""
    for ty in range(TILE_ROWS):
        for tx in range(TILE_COLS):
            blk = color_layer[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            if transparent:
                vals = blk[blk >= 0]
                cols = list(dict.fromkeys(vals.tolist()))
            else:
                cols = list(dict.fromkeys(blk.ravel().tolist()))
            yield tx, ty, cols


def pack_layers(layers, bins):
    """Encode one or more indexed layers sharing `bins`.
    layers: list of (name, color_idx int32 array HxW, transparent bool, priority_bit)
    returns per-layer dict(chr bytes, map bytes, tiles, pal_used)."""
    block_info = {}
    requests = []
    for li, (name, arr, transparent, prio) in enumerate(layers):
        for tx, ty, cols in blocks_of(arr, transparent):
            block_info[(li, tx, ty)] = cols
            if cols:
                requests.append((len(cols), li, tx, ty, cols))
    requests.sort(key=lambda r: (-r[0], r[1], r[2], r[3]))
    assigned = {}
    for _, li, tx, ty, cols in requests:
        assigned[(li, tx, ty)] = bins.assign(cols)

    result = []
    for li, (name, arr, transparent, prio) in enumerate(layers):
        blank = np.zeros((8, 8), np.uint8)
        tile_index = {blank.tobytes(): 0}
        tile_pens = [blank]
        mapw = np.zeros(1024, np.uint16)
        for ty in range(TILE_ROWS):
            for tx in range(TILE_COLS):
                blk = arr[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
                cols = block_info[(li, tx, ty)]
                if not cols:
                    continue
                bi, mapping = assigned[(li, tx, ty)]
                pens = np.zeros((8, 8), np.uint8)
                for yy in range(8):
                    for xx in range(8):
                        c = int(blk[yy, xx])
                        if transparent and c < 0:
                            continue
                        pens[yy, xx] = mapping[c]
                key = pens.tobytes()
                ti = tile_index.get(key)
                if ti is None:
                    ti = len(tile_pens)
                    if ti > 1023:
                        raise ValueError(f'{name}: more than 1024 unique tiles')
                    tile_index[key] = ti
                    tile_pens.append(pens)
                mapw[ty * 32 + tx] = ti | (bi << 10) | ((1 if prio else 0) << 13)
        chr_bytes = snesgfx.enc_tiles(np.array(tile_pens)) if tile_pens else b''
        result.append({'name': name, 'tiles': len(tile_pens), 'chr': chr_bytes,
                       'map': mapw.astype('<u2').tobytes(), 'pal_used': len(bins.bins)})
    return result


def build_package(s16, state, label='screen'):
    words = s16.palette_words(state['paletteram'])
    rgb555 = s16.palette_rgb555(words)
    layers = s16.render(state)
    bg_idx = resample_x(layers['bg']).astype(np.int32)
    fgt_idx = resample_x(layers['fgtext']).astype(np.int32)
    spr_idx = resample_x(layers['spr']).astype(np.int32)

    rgb_i = rgb555.astype(np.int32)
    bg_col = np.where(bg_idx >= 0, rgb_i[np.clip(bg_idx, 0, 2047)], -1).astype(np.int32)
    fgt_col = np.where(fgt_idx >= 0, rgb_i[np.clip(fgt_idx, 0, 2047)], -1).astype(np.int32)
    spr_col = np.where(spr_idx >= 0, rgb_i[np.clip(spr_idx, 0, 2047)], -1).astype(np.int32)

    bg_bins = PaletteBins(max_bins=8, max_colors=15)
    bg_res = pack_layers([('bg1', bg_col, False, 0), ('bg2', fgt_col, True, 1)], bg_bins)
    obj_bins = PaletteBins(max_bins=8, max_colors=15)

    # ---- OBJ tiles / OAM (8x8 sprites, one OAM entry per non-empty 8x8 block)
    tile_index = {}
    tile_pens = []
    oam = []
    obj_blocks = []
    for ty in range(TILE_ROWS):
        for tx in range(TILE_COLS):
            blk = spr_col[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            cols = list(dict.fromkeys(blk[blk >= 0].tolist()))
            if cols:
                obj_blocks.append((len(cols), tx, ty, cols))
    obj_map = {}
    for _, tx, ty, cols in sorted(obj_blocks, key=lambda r: (r[2], r[1])):
        obj_map[(tx, ty)] = obj_bins.assign(cols)
    for _, tx, ty, cols in obj_blocks:
            bi, mapping = obj_map[(tx, ty)]
            blk = spr_col[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
            pens = np.zeros((8, 8), np.uint8)
            for yy in range(8):
                for xx in range(8):
                    c = int(blk[yy, xx])
                    if c >= 0:
                        pens[yy, xx] = mapping[c]
            key = pens.tobytes()
            ti = tile_index.get(key)
            if ti is None:
                ti = len(tile_pens)
                if ti > 511:
                    raise ValueError('obj: more than 512 unique 8x8 tiles (8 KiB OBJ VRAM limit)')
                tile_index[key] = ti
                tile_pens.append(pens)
            oam.append((tx * 8, ty * 8, ti, bi, 3))
    obj_chr = snesgfx.enc_tiles(np.array(tile_pens)) if tile_pens else b''
    if len(oam) > 128:
        raise ValueError(f'{len(oam)} 8x8 sprites > 128 OAM entries')
    if bg_res[0]['tiles'] > 512 or bg_res[1]['tiles'] > 768:
        raise ValueError('BG tile budget exceeded (BG1 max 512, BG2 max 768 tiles in the VRAM map)')
    oam_buf = bytearray(544)
    for i in range(128):
        o = i * 4
        if i < len(oam):
            x, y, ti, pal, pri = oam[i]
            oam_buf[o + 0] = x & 0xFF
            oam_buf[o + 1] = y & 0xFF
            oam_buf[o + 2] = ti & 0xFF
            oam_buf[o + 3] = ((pri & 3) << 4) | ((pal & 7) << 1) | ((ti >> 8) & 1)
        else:
            oam_buf[o + 1] = 0xF0            # hidden below the screen
    # high table (32 bytes) stays zero

    # ---- CGRAM: 256 words
    cgram = np.zeros(256, np.uint16)
    for bi, b in enumerate(bg_bins.bins):
        for colour, pen in b.items():
            cgram[bi * 16 + pen] = colour
    for bi, b in enumerate(obj_bins.bins):
        for colour, pen in b.items():
            cgram[128 + bi * 16 + pen] = colour
    for bi, b in enumerate(bg_bins.bins):
        cgram[bi * 16 + 0] = cgram[0]        # transparent pen = backdrop colour 0
    pal_bytes = cgram.astype('<u2').tobytes()

    # ---- package
    secs = [('pal', pal_bytes), ('bg1_chr', bg_res[0]['chr']), ('bg2_chr', bg_res[1]['chr']),
            ('obj_chr', obj_chr), ('bg1_map', bg_res[0]['map']), ('bg2_map', bg_res[1]['map']),
            ('oam', bytes(oam_buf))]
    off = HDR_SIZE
    offs = {}
    body = bytearray()
    for name, data in secs:
        cur = off + len(body)
        # DMA cannot cross a 32 KiB LoROM bank: pad a section that would straddle a bank boundary
        if cur // PKG_BANK != (cur + len(data) - 1) // PKG_BANK:
            pad = PKG_BANK - (cur % PKG_BANK)
            body += bytes(pad)
            cur += pad
        offs[name] = cur
        body += data
    total = HDR_SIZE + len(body)
    if total > 0xFFF0:
        raise ValueError(f'package {total} bytes > 65520 (64 KiB offset limit): {label}')
    hdr = struct.pack(HDR_FMT, b'S6', 1, bg_res[0]['tiles'],
                      bg_res[1]['tiles'], len(tile_pens), len(oam),
                      offs['bg1_chr'], offs['bg2_chr'], offs['obj_chr'],
                      offs['bg1_map'], offs['bg2_map'], offs['oam'], offs['pal'], total, 0)
    assert len(hdr) == HDR_SIZE, len(hdr)
    pkg = hdr + bytes(body)
    info = {'label': label, 'bytes': len(pkg), 'bg1_tiles': bg_res[0]['tiles'], 'bg2_tiles': bg_res[1]['tiles'],
            'obj_tiles': len(tile_pens), 'oam': len(oam), 'bg_bins': len(bg_bins.bins),
            'obj_bins': len(obj_bins.bins), 'bg_remapped': bg_bins.remapped, 'obj_remapped': obj_bins.remapped,
            'offsets': offs}
    return pkg, info


def decode_package_preview(pkg):
    """Software render of a package exactly as the SNES PPU would show it (256x224 RGB)."""
    (magic, ver, n1, n2, no, noam, o1, o2, oo, m1, m2, oam_off, pal_off, total, _res) = struct.unpack_from(HDR_FMT, pkg, 0)
    assert magic == b'S6'
    cgram = np.frombuffer(pkg[pal_off:pal_off + 512], '<u2')
    bg_pal = snesgfx.dec_pal(pkg[pal_off:pal_off + 256])
    obj_pal = snesgfx.dec_pal(pkg[pal_off + 256:pal_off + 512])
    def tiles_at(off, n):
        return snesgfx.dec_tiles(pkg[off:off + n * 32], 4)
    t1 = tiles_at(o1, n1); t2 = tiles_at(o2, n2); to = tiles_at(oo, no)
    m1w = np.frombuffer(pkg[m1:m1 + 2048], '<u2')
    m2w = np.frombuffer(pkg[m2:m2 + 2048], '<u2')
    img = np.zeros((VIEW_H, VIEW_W, 3), np.uint8)
    # low priority layer BG2? SNES high priority BG2(1) above BG1(0); draw in priority order: BG1 then BG2(prio1)
    for mapw, tiles in ((m1w, t1), (m2w, t2)):
        for ty in range(TILE_ROWS):
            for tx in range(TILE_COLS):
                w = int(mapw[ty * 32 + tx])
                t = w & 0x3FF
                if t >= len(tiles):
                    continue
                pn = (w >> 10) & 7
                tl = tiles[t]
                idx = tl.astype(np.int32) + pn * 16
                rgb = bg_pal[np.minimum(idx, 255)]
                block = img[ty * 8:ty * 8 + 8, tx * 8:tx * 8 + 8]
                if mapw is m1w:
                    block[:] = rgb
                else:
                    mask = tl > 0
                    block[mask] = rgb[mask]
    # OAM (obj always above BG)
    oam = pkg[oam_off:oam_off + 512]
    for i in range(128):
        b0, b1, b2, b3 = oam[i * 4:i * 4 + 4]
        y = b1
        if y >= 224 or y + 8 <= 0:
            continue
        x = b0 + (256 if False else 0)      # high table is zero
        ti = b2 | ((b3 & 1) << 8)
        if ti >= len(to):
            continue
        pal = (b3 >> 1) & 7
        tl = to[ti]
        idx = tl.astype(np.int32) + pal * 16
        rgb = obj_pal[np.minimum(idx, 255)]
        for yy in range(8):
            sy = y + yy
            if not (0 <= sy < VIEW_H): continue
            for xx in range(8):
                sx = x + xx
                if 0 <= sx < VIEW_W and tl[yy, xx] != 0:
                    img[sy, sx] = rgb[yy, xx]
    return img


def build_screen(s16, state, label, out_png=None):
    pkg, info = build_package(s16, state, label)
    if out_png:
        img = decode_package_preview(pkg)
        Image.fromarray(img).save(out_png)
        info['preview'] = out_png
    return pkg, info


if __name__ == '__main__':
    from s16_romset import load_set
    from s16_gfx import System16B, load_state
    _, regs = load_set()
    s16 = System16B(regs)
    if len(sys.argv) < 4:
        print(__doc__)
        raise SystemExit(2)
    pkg, info = build_screen(s16, load_state(sys.argv[2]), sys.argv[1], sys.argv[3])
    Path(sys.argv[1]).write_bytes(pkg)
    print(info)
