#!/usr/bin/env python3
"""(USF2 FIGHTERS, VKEN_DASH) usf2's new CPS2 images -> port poses in UNUSED frame slots of the base fighter's FTR2
table (no ROM room for new entries: Ken's FTR2 bank $C6 is full), written as in-place ROM patches + one MSU block.
  V.Ken dash lunge 0x24C4F4 -> Ken FTR2 slot 97 (a raw PS1 body record no step shows: a composite's sub-sprite part)
usage: usf2_newpose.py <tree> <msu offset (512-aligned)> <base ROM of that tree (unpatched ULTRA build)>
writes <tree>/data/usf2_patches.json + usf2_pose_*.bin, <tree>/data/usf2_newposes.msu (the MSU block) and
<tree>/data/usf2_newposes.json (report)."""
import hashlib, json, os, struct, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
os.environ.setdefault('SFC_XSCALE', '7/10')
import cpsimg, mkframe
POSES = [  # (name, cps2 image, cast id, slot, FTR2 file offset, ANM1 file offset)
    ('vken_dash', 0x24C4F4, 4, 97, 0x060000, 0x150000),
]
def main():
    tree, msu_off, base_rom = sys.argv[1], int(sys.argv[2]), sys.argv[3]
    assert msu_off % 512 == 0
    rom = open(base_rom, 'rb').read()
    data = os.path.join(tree, 'data')
    patches, block, report = [], bytearray(), []
    for name, img_addr, cid, slot, ftr, anm in POSES:
        assert rom[ftr:ftr + 4] == b'FTR2' and rom[anm:anm + 4] == b'ANM1'
        nf, ftab = struct.unpack_from('<HH', rom, ftr + 4)
        assert slot < nf
        eo = ftr + ftab + 16 * slot                      # (base $0000 tables: addresses = bank offsets)
        old = struct.unpack_from('<IHBBHHHBB', rom, eo)
        cells_addr, cap = old[1], old[2] + old[3]
        im, x0, y0 = cpsimg.image(img_addr)
        f = mkframe.patched_frame(cid, cpsimg.snes_pens(im), x0, y0)
        assert f['n16'] + f['n8'] <= cap, (name, f['n16'] + f['n8'], cap)
        mo = msu_off + len(block)
        block += f['tiles']
        block += b'\0' * (-len(block) % 512)
        ent = struct.pack('<IHBBHHHBB', mo, cells_addr, f['n16'], f['n8'], f['s1'], f['s2f'], f['s2n'], f['split'], f['flags'])
        bt = struct.unpack_from('<H', rom, anm + 16)[0]
        bo = anm + bt + 8 * slot
        box = struct.pack('<hhhh', *f['box'])
        for off, blob, tag in ((eo, ent, 'entry'), (ftr + cells_addr, f['cells'], 'cells'), (bo, box, 'box')):
            fn = f'usf2_pose_{name}_{tag}.bin'
            open(os.path.join(data, fn), 'wb').write(blob)
            patches.append([off, fn, f'{name} {tag}', hashlib.sha256(rom[off:off + len(blob)]).hexdigest()])
        report.append(dict(name=name, image=hex(img_addr), fighter=cid, slot=slot, msu=mo, tiles=f['ntiles'],
                           n16=f['n16'], n8=f['n8'], box=f['box'], old_entry=list(old)))
    json.dump(patches, open(os.path.join(data, 'usf2_patches.json'), 'w'), indent=1)
    open(os.path.join(data, 'usf2_newposes.msu'), 'wb').write(block)
    json.dump(dict(msu_offset=msu_off, msu_bytes=len(block), poses=report), open(os.path.join(data, 'usf2_newposes.json'), 'w'), indent=1)
    print(json.dumps(report), len(block))
main()
