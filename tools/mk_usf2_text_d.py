#!/usr/bin/env python3
"""(USF2 d) Evil Ryu's / Violent Ken's own win quotes (usf2 0x17E-0x186) and picture-show endings (usf2 scripts 17 /
18, pictures 103-110), with the TEXT helper's converters (big/text/tools/mk_usf2_text.py, unchanged).

The release-c text blob (big/text/usf2_text_media.bin, MSU 325,806,080, 4,758,990 B: next block 50 B after it) keeps its
place and size: only its header changes (quote offset table +0x1900 entries 0x7E..0x86, ending directory +0x1B20
entries 17 / 18). The new records go into a second block TEXT2 at base2 (absolute MSU offsets, as the first blob).
Ending music: Evil Ryu = Ryu's theme (MUSIC[0]), Violent Ken = Ken's (MUSIC[4]) (usf2 plays one staff-roll theme).
API: build(base2) -> (blob1 bytes, blob2 bytes, info); used by tools/mk_usf2_msu.py.
usage (preview): python3 -I mk_usf2_text_d.py <base2>"""
import json, struct, sys
from pathlib import Path
B = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front')
sys.path.insert(0, str(B / 'text/tools'))
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/tools')
import mk_usf2_text as T                          # noqa: E402
from pages import w, l                            # noqa: E402

NEW_Q = list(range(0x7E, 0x87))
NEW_E = {17: 0, 18: 4}                            # roster -> the MUSIC entry used

def build(base2):
    blob1 = bytearray((B / 'text/usf2_text_media.bin').read_bytes())
    assert len(blob1) == 4758990
    out = B / 'assets-usf2/textd'; out.mkdir(parents=True, exist_ok=True)
    T.OUT = out
    T.NOT_PORTED_Q = set()
    blob2 = bytearray()
    def add(b, align=2):
        while len(blob2) % align:
            blob2.append(0)
        o = len(blob2); blob2.extend(b)
        return base2 + o
    recs, qinfo = T.build_quotes(None)
    for q in NEW_Q:
        assert struct.unpack_from('<I', blob1, T.QOFF + 4 * q)[0] == 0
        struct.pack_into('<I', blob1, T.QOFF + 4 * q, add(recs[q]))
    info = dict(quotes={hex(0x100 + q): qinfo[q] for q in NEW_Q}, endings={})
    for i, mi in NEW_E.items():
        assert struct.unpack_from('<I', blob1, T.EDIR + 4 * i)[0] == 0
        a = l(0x3cfd30 + 4 * i); n = w(a)
        hdr = [w(a + 2 * k) for k in range(12)]
        ents = [dict(start=w(a + 24 + 8 * k), pic=w(a + 24 + 8 * k + 2), text=l(a + 24 + 8 * k + 4)) for k in range(n)]
        anim = [l(l(a + 16) + 4 * k) for k in range(w(a + 20))] if l(a + 16) else []
        picoff, textoff = {}, {}
        for e in ents:
            if e['pic'] not in picoff:
                rec, shown, nt = T.build_picture(e['pic'])
                picoff[e['pic']] = add(rec)
                from PIL import Image
                Image.fromarray(shown).save(out / f'pic_{e["pic"]}.png')
        for t in [e['text'] for e in ents] + anim:
            if t not in textoff:
                rec, ix = T.build_textpage(t)
                textoff[t] = add(rec)
        r = struct.pack('<8H', n, hdr[1], hdr[2], hdr[3], hdr[4], hdr[5], len(anim), T.MUSIC[mi])
        for e in ents:
            r += struct.pack('<HII', e['start'], picoff[e['pic']], textoff[e['text']])
        for t in anim:
            r += struct.pack('<I', textoff[t])
        assert len(r) <= 256
        struct.pack_into('<I', blob1, T.EDIR + 4 * i, add(r))
        info['endings'][i] = dict(script=hex(a), pages=n, end=hdr[1], pictures=sorted(picoff), music=T.MUSIC[mi])
    return bytes(blob1), bytes(blob2), info

if __name__ == '__main__':
    b1, b2, info = build(int(sys.argv[1]))
    print(len(b1), len(b2)); print(json.dumps(info, indent=1)[:3000])
