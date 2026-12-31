#!/usr/bin/env python3
"""(USF2, owner 2026-12-06 "Leave turbo 3 out, default to 2") the select's SELECT GAME SPEED panels without the "3":
panels 17 / 18 (choice 1 / 2) of both sides: "3" (and its highlight) erased, "Fast" moved under the "2"; re-packed
(mk_select_native.packet) and written over the old panels in big/assets-usf2/usf2_media.bin (same 8578-byte slots,
Usf2PortraitOffsets). usage: python3 -I mk_usf2_speed2.py <tree>"""
import re, sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/tools'); sys.path.insert(0, str(Path(__file__).resolve().parent))
import mk_select_native as MSN
from packet import render
B = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front'); BASE = 316622336
tree = Path(sys.argv[1])
offs = [int(v) for v in re.findall(r'\.DD (\d+)', (tree / 'data/usf2_portraits.inc').read_text())]
blob = bytearray((B / 'assets-usf2/usf2_media.bin').read_bytes())
for side in range(2):
    for pid in (17, 18):
        o = offs[side * 41 + pid] - BASE
        a = render(bytes(blob[o:o + 8578]))
        xs = np.nonzero(a[:, :, 3].any(0))[0]; x0 = xs.min()          # the panel's left edge
        r = a.copy()
        r[84:107, x0 + 47:x0 + 72] = 0                                  # the "3" (+ its highlight box)
        e = min(x0 + 72, 256)
        fast = a[104:116, x0 + 46:e].copy()
        r[104:116, x0 + 46:e] = 0
        dst = r[104:116, x0 + 27:x0 + 27 + fast.shape[1]]
        m = fast[:, :, 3] > 0
        dst[m] = fast[m]
        Image.fromarray(r).save(B / f'assets-usf2/portraits/speed2_{side}_{pid}.png')
        data, _, _ = MSN.packet(r, side)
        assert len(data) == 8578
        blob[o:o + 8578] = data
(B / 'assets-usf2/usf2_media.bin').write_bytes(bytes(blob))
print('speed panels rewritten')
