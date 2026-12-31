#!/usr/bin/env python3
"""(USF2 d) usf2's Japanese voice clips for Cammy and Dee Jay (usf2 forces the Japan ids in every region; FIGHTSYS.md 7)
IN PLACE of the port's English stream data (ULTRA ROM patch; the SSF2T build keeps the English ones).
Sources: tools/qsplay renders of usf2 sound ids through the game's own Z80 program + QSound HLE (big/snd/wav/u_<id>.wav).
Roles: usf2 World clip X = PS1 clip k (tools/snd_match.py, spectral-envelope correlation 0.56-0.74, next best <= 0.29):
  Cammy  World 0xC7 = PS1 own 9, Japan 0xC5;  World 0x17A = own 0, Japan 0x17B;  World 0x17C = own 2, Japan 0x17D
  Dee Jay World 0x1C2 = own 9, Japan 0x1C0
Each Japanese clip -> the stream's existing block count (16 kHz, 16 samples per block): trimmed (-40 dB), a clip longer
than its slot is time-compressed with a simple WSOLA (pitch kept), shorter ones end in silence; then mk_sound.py's
own chain (16 kHz resample, Gaussian pre-emphasis, peak gains 0.9 / 0.95, BRR) and its quad packing (3 quads per
block, sequence byte by the triple's parity). Patches: data/usf2_front_patches.json [[file offset, data file, name,
sha256 of the bytes replaced]] applied by mk_sandbox.py in the ULTRA build (after FIGHTERS' patches).
usage: python3 -I mk_usf2_jpvoice.py <tree> <v44 rom>"""
import hashlib, json, re, sys, wave
from pathlib import Path
import numpy as np
sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/tools'); sys.path.insert(0, '@@ROOT@@/inputs/home/oldman/sfc/src/spc')
import mk_sound as MS
import brr
W = Path('@@ROOT@@/inputs/mnt/data/sfc-usf2-front/snd/wav')
# stream 126 = cammy own 0 (World 0x17A), 127 = own 2 (World 0x17C), 131 = own 9 (World 0xC7), 151 = deejay own 9
JOBS = [('cammy', 126, '17B'), ('cammy', 127, '17D'), ('cammy', 131, 'C5'), ('deejay', 151, '1C0')]

def load(p):
    w = wave.open(str(p)); a = np.frombuffer(w.readframes(w.getnframes()), '<i2').astype(float).reshape(-1, 2).mean(1)
    r = w.getframerate(); m = np.abs(a) > 0.01 * np.abs(a).max(); i = np.nonzero(m)[0]
    return a[i[0]:i[-1] + 1], r

def wsola(x, ratio, sr):
    """time-compress x by ratio (< 1 = shorter), 30 ms Hann frames, 50 % overlap, +-8 ms similarity search"""
    N = int(0.03 * sr); H = N // 2; tol = int(0.008 * sr); win = np.hanning(N)
    out = np.zeros(int(len(x) * ratio) + 2 * N); norm = np.zeros_like(out)
    ha = H / ratio; pos = 0.0; prev = None; k = 0
    while True:
        c = int(pos)
        if c + N + tol >= len(x): break
        best = c
        if prev is not None:
            tgt = x[prev + H:prev + H + N]
            if len(tgt) == N:
                bs = -1e18
                for d in range(-tol, tol + 1):
                    s = c + d
                    if s < 0 or s + N > len(x): continue
                    v = float(np.dot(x[s:s + N], tgt))
                    if v > bs: bs, best = v, s
        out[k * H:k * H + N] += x[best:best + N] * win; norm[k * H:k * H + N] += win
        prev = best; pos += ha; k += 1
    norm[norm < 1e-6] = 1
    return (out / norm)[:int(len(x) * ratio)]

def desc(tree):
    t = (Path(tree) / 'data/snd.inc').read_text().split('\nStrDesc:')[1]
    d = {}
    for b, a, n, left, k in re.findall(r'\.DB \$([0-9A-F]+)\n\s*\.DW \$([0-9A-F]+), (\d+), (\d+)\s*; (\d+):', t):
        d[int(k)] = (int(b, 16), int(a, 16), int(n), int(left))
    return d

def fileoff(bank, addr):
    return (0x400000 if bank < 0xC0 else 0) + ((bank & 0x3F) << 16) + addr

def main(tree, v44):
    rom = Path(v44).read_bytes(); D = desc(tree); pat = []; info = []
    for fighter, sid, uid in JOBS:
        bank, addr, nb, left = D[sid]; assert left >= nb
        off = fileoff(bank, addr); old = rom[off:off + nb * 12]
        x, sr = load(W / f'u_{uid}.wav')
        x = x - x.mean()
        y = brr.resample(x, sr, MS.STREAM_RATE)
        need = nb * 16; ratio = 1.0
        if len(y) > need:
            ratio = need / len(y); y = wsola(y, ratio, MS.STREAM_RATE)
        y = np.concatenate([y, np.zeros(max(0, need - len(y)))])[:need]
        nf = int(MS.STREAM_RATE * 0.005); y[-nf:] *= np.linspace(1, 0, nf)
        y = y * min(1.0, 0.9 * 32767 / max(np.abs(y).max(), 1))
        if MS.GAUSS_COMP:
            y = brr.gauss_comp(y, MS.STREAM_PITCH)
        y = y * min(1.0, 0.95 * 32767 / max(np.abs(y).max(), 1))
        y = np.clip(np.round(y), -32768, 32767).astype(np.int16)
        b9 = bytes(brr.encode(y, None)); assert len(b9) == nb * 9, (len(b9), nb)
        q = bytearray(nb * 12)
        for k in range(nb):
            for t in range(3):
                tri = 3 * k + t
                q[12 * k + 4 * t:12 * k + 4 * t + 3] = b9[9 * k + 3 * t:9 * k + 3 * t + 3]
                q[12 * k + 4 * t + 3] = MS.SEQ0 if tri % 2 == 0 else MS.SEQ1
        # the packing must reproduce the old quads' sequence bytes exactly
        assert all(q[i] == old[i] for i in range(3, len(q), 4)), 'sequence bytes differ'
        fn = f'usf2_jpv_{fighter}_{sid}.bin'
        (Path(tree) / 'data' / fn).write_bytes(bytes(q))
        pat.append([off, fn, f'{fighter} stream {sid} <- usf2 0x{uid} (Japanese)', hashlib.sha256(old).hexdigest()])
        dec = brr.decode_stream(b9)
        wv = wave.open(str(W / f'port_jp_{fighter}_{sid}.wav'), 'wb'); wv.setnchannels(1); wv.setsampwidth(2); wv.setframerate(16000)
        wv.writeframes(np.clip(dec, -32768, 32767).astype('<i2').tobytes()); wv.close()
        info.append((fighter, sid, uid, nb, round(len(x) / sr, 3), round(ratio, 3)))
    (Path(tree) / 'data/usf2_front_patches.json').write_text(json.dumps(pat, indent=1))
    for i in info:
        print('stream', i)

if __name__ == '__main__':
    main(sys.argv[1], sys.argv[2])
