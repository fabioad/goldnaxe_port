"""The port's MSU FMV blocks (SFTM-FMV format, notes in ~/sftm/notes/FMV.md 4): read / write helpers (python3 -I)."""
import struct
import numpy as np
from snesgfx import dec_tiles, enc_tiles

def read_block(f, base):
    f.seek(base); d = f.read(0x1000)
    assert d[:8] == b'SFTM-FMV', d[:8]
    ver, nmov, height, vis = struct.unpack_from('<4H', d, 8)
    assert nmov == 1
    name, off, nfr, step, track, maxrec, nbytes = struct.unpack_from('<8sIHHHHI', d, 16)
    f.seek(base + off); body = f.read(nbytes)
    recs, p = [], 0
    for i in range(nfr):
        fi, nt, bb, fl = struct.unpack_from('<4H', body, p)
        hdr = body[p:p + 32]; pal = body[p + 32:p + 288]; b = body[p + 288:p + 288 + bb]
        assert bb == 1664 + 32 * nt
        recs.append(dict(hdr=hdr, fi=fi, pal=pal, map=np.frombuffer(b[:1664], '<u2').copy(), tiles=dec_tiles(b[1664:])))
        p += 288 + bb
    assert p == nbytes, (p, nbytes)
    return dict(dirhdr=d[:16], entry=d[16:48], dirpad=d[48:0x1000], name=name, off=off, nfr=nfr, step=step,
                track=track, maxrec=maxrec, nbytes=nbytes, height=height, vis=vis, recs=recs)

def cells(rec):
    """-> (26, 32, 8, 8) pixel indices (0..15) and (26, 32) palette numbers, flips applied."""
    m = rec['map'].reshape(26, 32); t = rec['tiles']
    px = np.zeros((26, 32, 8, 8), np.uint8); pn = ((m >> 10) & 7).astype(np.uint8)
    for y in range(26):
        for x in range(32):
            w = int(m[y, x]); n = (w & 0x3FF) - 52
            assert 0 <= n < len(t), (w, len(t))
            tl = t[n]
            if w & 0x4000: tl = tl[:, ::-1]
            if w & 0x8000: tl = tl[::-1]
            px[y, x] = tl
    return px, pn

def pal5(b):
    v = np.frombuffer(b, '<u2').astype(np.int32)
    return np.stack([v & 31, (v >> 5) & 31, (v >> 10) & 31], 1)

def image5(rec):
    px, pn = cells(rec); P = pal5(rec['pal'])
    idx = px.astype(np.int32) + pn[:, :, None, None].astype(np.int32) * 16
    img = P[idx]                                  # (26, 32, 8, 8, 3)
    return img.transpose(0, 2, 1, 3, 4).reshape(208, 256, 3)

def encode_record(rec, px, pn, extra_flags=None):
    """px (26,32,8,8) indices, pn (26,32) palettes -> header + palette + body bytes (dedupe tiles with flips)."""
    tiles, ids, m = [], {}, np.zeros((26, 32), np.uint16)
    for y in range(26):
        for x in range(32):
            t = px[y, x]; hit = None
            for fl, v in ((0, t), (0x4000, t[:, ::-1]), (0x8000, t[::-1]), (0xC000, t[::-1, ::-1])):
                k = v.tobytes()
                if k in ids:
                    hit = ids[k] | fl; break
            if hit is None:
                ids[t.tobytes()] = len(tiles); hit = len(tiles); tiles.append(t)
            m[y, x] = (hit + 52) | (int(pn[y, x]) << 10) | (int(rec['map'][y * 32 + x]) & 0x2000)
    body = m.astype('<u2').tobytes() + enc_tiles(np.array(tiles))
    hdr = bytearray(rec['hdr']); struct.pack_into('<HHH', hdr, 0, rec['fi'], len(tiles), len(body))
    return bytes(hdr) + rec['pal'] + body

def write_block(blk, recbytes):
    body = b''.join(recbytes)
    maxrec = max(len(r) for r in recbytes)
    entry = struct.pack('<8sIHHHHI', blk['name'], blk['off'], blk['nfr'], blk['step'], blk['track'], maxrec, len(body)) + blk['entry'][24:]
    d = blk['dirhdr'] + entry + blk['dirpad']
    assert len(d) == 0x1000 == blk['off']
    return d + body
