#!/usr/bin/env python3
"""Sega System 16B ROM-set loader for Golden Axe (portable to other System 16B sets).

The MAME ROM definitions (ROM_LOAD / ROM_LOAD16_BYTE / ROM_CONTINUE) are described here as plain tables.
The loader validates sizes and CRC32 and returns the same regions MAME builds for the machine:

  maincpu   0x080000  Motorola 68000 program (big-endian 16-bit words)
  tiles     0x060000  three 3bpp planar tile planes (128 KiB each)
  sprites   0x1c0000  14 banks x 128 KiB, 16-bit big-endian sprite words
  soundcpu  0x090000  Z80 program (0x00000-0x07fff) + uPD7759 sample ROM (0x10000-0x2ffff)
  mcu       0x001000  Intel i8751 protection MCU program (317-0123a.c2 in the goldnaxe set)

Other System 16B games only need another descriptor in SETS (the regions are the same kinds of data).
usage: python3 -I s16_romset.py [zip] [outdir]   -> prints checksums and optionally unpacks regions
"""
import sys
import zipfile
import zlib
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
DEFAULT_ZIP = ROOT / 'game' / 'goldnaxe.zip'

# (file, offset_in_file, length) -- offsets are the ones MAME uses for the region; byte lanes follow XML.
GOLDENAXE = {
    'name': 'goldnaxe',
    'title': 'Golden Axe (set 6, US, 8751 317-123A)',
    'regions': {
        # region: size in bytes, list of (filename, destination offset, length, step)
        # step 2 means ROM_LOAD16_BYTE / ROM_CONTINUE (interleaved even/odd bytes)
        'maincpu': (0x080000, [
            ('epr-12545.ic2', 0x000000, 0x040000, 2, 0xa97c4e4d, False),
            ('epr-12544.ic1', 0x000001, 0x040000, 2, 0x5e38f668, False),
        ]),
        'tiles': (0x060000, [
            ('epr-12385.ic19', 0x000000, 0x020000, 1, 0xb8a4e7e0, False),
            ('epr-12386.ic20', 0x020000, 0x020000, 1, 0x25d7d779, False),
            ('epr-12387.ic21', 0x040000, 0x020000, 1, 0xc7fcadf3, False),
        ]),
        'sprites': (0x1c0000, [
            ('mpr-12378.ic9', 0x000001, 0x040000, 2, 0x119e5a82, True),   # low 128K at 0x000000, high 128K at 0x100000
            ('mpr-12379.ic12', 0x000000, 0x040000, 2, 0x1a0e8c57, True),
            ('mpr-12380.ic10', 0x040001, 0x040000, 2, 0xbb2c0853, True),
            ('mpr-12381.ic13', 0x040000, 0x040000, 2, 0x81ba6ecc, True),
            ('mpr-12382.ic11', 0x080001, 0x040000, 2, 0x81601c6f, True),
            ('mpr-12383.ic14', 0x080000, 0x040000, 2, 0x5dbacf7a, True),
        ]),
        'soundcpu': (0x090000, [
            ('epr-12390.ic8', 0x000000, 0x008000, 1, 0x399fc5f5, False),
            ('mpr-12384.ic6', 0x010000, 0x020000, 1, 0x6218d8e7, False),
        ]),
        'mcu': (0x001000, [
            ('317-0123a.c2', 0x000000, 0x001000, 1, 0xcf19e7d4, False),
        ]),
    },
}
SETS = {'goldnaxe': GOLDENAXE}


def _fill_region(z, size, parts, cache):
    out = bytearray(size)
    for name, dst, length, step, crc, split in parts:
        if name not in cache:
            cache[name] = z.read(name)
        data = cache[name]
        if len(data) != length:
            raise ValueError(f'{name}: expected {length} bytes, got {len(data)}')
        got = zlib.crc32(data) & 0xffffffff
        if got != crc:
            raise ValueError(f'{name}: CRC32 {got:08x} != expected {crc:08x}')
        # ROM_CONTINUE: a 2-lane ROM bigger than one 128K bank continues in the next bank (MAME XML offsets)
        if split:
            half = len(data) // 2
            lane = dst & 1
            base = dst & ~1
            # ROM_CONTINUE: first 128 KiB in the base 128 KiB bank, second 128 KiB at +0x100000
            out[base + lane: base + lane + 2 * half: 2] = data[:half]
            out[base + 0x100000 + lane: base + 0x100000 + lane + 2 * half: 2] = data[half:]
        elif step == 2:
            lane = dst & 1
            n = len(data)
            out[lane: lane + 2 * n: 2] = data   # lane 0 = even bytes, lane 1 = odd bytes
        else:
            out[dst:dst + length] = data
    return bytes(out)


def load_set(zip_path=DEFAULT_ZIP, set_name='goldnaxe'):
    spec = SETS[set_name]
    z = zipfile.ZipFile(zip_path)
    cache = {}
    regions = {}
    for rname, (size, parts) in spec['regions'].items():
        regions[rname] = _fill_region(z, size, parts, cache)
    return spec, regions


def main(argv):
    zp = Path(argv[1]) if len(argv) > 1 else DEFAULT_ZIP
    spec, regions = load_set(zp)
    print(f"{spec['name']}: {spec['title']}")
    for k, v in regions.items():
        print(f'  {k:9s} {len(v):#08x} crc32 {zlib.crc32(v) & 0xffffffff:08x}')
    if len(argv) > 2:
        out = Path(argv[2]); out.mkdir(parents=True, exist_ok=True)
        for k, v in regions.items():
            (out / f'{k}.bin').write_bytes(v)
        print(f'unpacked to {out}')


if __name__ == '__main__':
    main(sys.argv)
