#!/usr/bin/env python3
"""(USF2 d) which PS1 voice clip (build/sound/wav/<fighter>/NN_ps1.wav) is usf2's World clip X: correlation of
log-mel-ish spectrogram envelopes (16 kHz, 20 ms frames, best time lag). usage: snd_match.py <fighter> <usf2 wav>..."""
import sys, wave, glob, os
import numpy as np
def load(p, sr=16000):
    w = wave.open(p); n = w.getnchannels(); r = w.getframerate()
    a = np.frombuffer(w.readframes(w.getnframes()), '<i2').astype(float).reshape(-1, n).mean(1)
    t = np.arange(0, len(a) / r, 1 / sr); a = np.interp(t, np.arange(len(a)) / r, a)
    m = np.abs(a) > 0.02 * np.abs(a).max(); i = np.nonzero(m)[0]
    return a[i[0]:i[-1] + 1] if len(i) else a
def spec(a, sr=16000, hop=320, nfft=512):
    fr = [np.abs(np.fft.rfft(a[k:k + nfft] * np.hanning(nfft))) for k in range(0, max(1, len(a) - nfft), hop)]
    S = np.log1p(np.array(fr))
    edges = np.geomspace(2, nfft // 2, 25).astype(int)
    return np.stack([S[:, edges[j]:edges[j + 1] + 1].mean(1) for j in range(24)], 1)
def score(A, B):
    best = -1
    for lag in range(-5, 6):
        a = A[max(0, lag):]; b = B[max(0, -lag):]; n = min(len(a), len(b))
        if n < 5: continue
        x = a[:n].ravel() - a[:n].mean(); y = b[:n].ravel() - b[:n].mean()
        c = (x @ y) / np.sqrt((x @ x) * (y @ y) + 1e-9) * n / max(len(A), len(B))
        best = max(best, c)
    return best
fighter = sys.argv[1]
ps1 = {os.path.basename(p)[:2]: spec(load(p)) for p in sorted(glob.glob(f'@@ROOT@@/inputs/home/oldman/sfc/build/sound/wav/{fighter}/*_ps1.wav'))}
for u in sys.argv[2:]:
    U = spec(load(u))
    r = sorted(((score(U, S), k) for k, S in ps1.items()), reverse=True)
    print(os.path.basename(u), [(k, round(s, 3)) for s, k in r[:4]])
