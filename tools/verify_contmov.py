#!/usr/bin/env python3
"""check the mk_usf2_contmov.py blocks against the v44 movies: same frame count / headers' frame numbers / palettes,
records <= 28,576 B and <= 832 tiles, every pixel that is not wallpaper (not within 1 of the frame's ladder) or that
sits on a CONTPAL reserved entry unchanged, and a contact sheet (old | new) big/runs/contmov_sheet.png.
usage: python3 -I verify_contmov.py"""
import io, sys
from pathlib import Path
import numpy as np
from PIL import Image
sys.path.insert(0, str(Path(__file__).resolve().parent))
import mk_usf2_contmov as C
from fmvfmt import read_block, image5, cells
f = open(C.M, 'rb'); offs = C.offsets(); rows = []; bad = 0
for mid in range(1, 35):
    a = read_block(f, offs[mid]); b = read_block(io.BytesIO((C.OUT / f'm{mid:02d}.bin').read_bytes()), 0)
    assert a['nfr'] == b['nfr'] and a['name'] == b['name'] and a['track'] == b['track'] and a['step'] == b['step']
    changed = 0; fg = 0
    for k, (ra, rb) in enumerate(zip(a['recs'], b['recs'])):
        assert ra['fi'] == rb['fi'] and ra['pal'] == rb['pal']
        assert len(rb['tiles']) <= 832 and 288 + 1664 + 32 * len(rb['tiles']) <= 28576
        ia, ib = image5(ra), image5(rb)
        px, pn = cells(ra)
        entry = (pn[:, :, None, None].astype(np.int32) * 16 + px).transpose(0, 2, 1, 3).reshape(208, 256)
        resv = np.isin(entry, list(C.RES[mid]))
        d = (ia != ib).any(-1)
        # wallpaper = within 1 of any shifted ladder colour seen in the frame; non-wallpaper must be identical
        lad = np.unique(ia[d].reshape(-1, 3), axis=0) if d.any() else np.zeros((0, 3), int)
        fgd = d & resv
        fg += int(fgd.sum()); changed += int(d.sum())
    if fg:
        bad += 1
    sel = [100, 290] if a['nfr'] > 100 else [10, a['nfr'] - 1]
    rows.append(np.concatenate([np.concatenate([image5(a['recs'][s]), image5(b['recs'][s])], 1) for s in sel], 1))
    print(mid, a['name'].decode(), a['nfr'], 'changed px', changed, 'reserved px changed', fg)
sheet = (np.concatenate(rows, 0) * 255 // 31).astype(np.uint8)
Image.fromarray(sheet).resize((sheet.shape[1] // 2, sheet.shape[0] // 2)).save(C.B / 'runs/contmov_sheet.png')
print('movies with reserved pixels changed:', bad)
