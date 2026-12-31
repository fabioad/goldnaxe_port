#!/usr/bin/env python3
"""(USF2 SNDE) find usf2 renders in a recording near their expected times: normalized cross-correlation (16 kHz mono)
within +-W s of the expected time + the envelope correlation (20 ms RMS) of the matched span.
usage: recfind.py <rec.wav> ID@seconds ..."""
import sys, wave
import numpy as np
W = 2.0
def load(p, sr=16000):
    w = wave.open(p); r = w.getframerate()
    a = np.frombuffer(w.readframes(w.getnframes()), '<i2').astype(float).reshape(-1, w.getnchannels()).mean(1)
    t = np.arange(0, len(a) / r, 1 / sr); return np.interp(t, np.arange(len(a)) / r, a)
def env(x, hop=320):
    n = len(x) // hop
    return np.sqrt((x[:n * hop].reshape(n, hop) ** 2).mean(1))
T = load(sys.argv[1])
print(f'{sys.argv[1]}: {len(T) / 16000:.2f} s')
for arg in sys.argv[2:]:
    uid, ts = arg.split('@'); ts = float(ts)
    A = load(f'@@ROOT@@/inputs/mnt/data/sfc-usf2-front/snde-work/wav/u_{uid}.wav')
    pk = np.abs(A).max(); i = np.nonzero(np.abs(A) > 0.02 * pk)[0]; A = A[i[0]:i[-1]]
    a0 = max(0, int((ts - W) * 16000)); seg = T[a0:int((ts + W) * 16000) + len(A)]
    n = 1 << int(np.ceil(np.log2(len(seg) + len(A))))
    c = np.fft.irfft(np.fft.rfft(seg, n) * np.conj(np.fft.rfft(A, n)), n)[:len(seg) - len(A) + 1]
    cs = np.concatenate([[0], np.cumsum(seg * seg)])
    e = np.sqrt(np.maximum(cs[len(A):len(A) + len(c)] - cs[:len(c)], 0) * (A @ A)) + 1e-9
    cc = np.where(cs[len(A):len(A) + len(c)] - cs[:len(c)] > 1e-3 * (A @ A), c / e, 0)   # silent spans: no match
    bk = int(cc.argmax()); best = cc[bk]
    x = seg[bk:bk + len(A)]
    ec = np.corrcoef(env(x), env(A))[0, 1]
    print(f'  {uid:5s} expected {ts:6.2f} s  found {(a0 + bk) / 16000:6.2f} s  waveform corr {best:.3f}  envelope corr {ec:.3f}')
