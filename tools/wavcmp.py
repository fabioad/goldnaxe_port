#!/usr/bin/env python3
"""wavcmp.py <dir> A:B ...  -> active duration of each and waveform similarity (max normalized xcorr, mono 16 kHz)"""
import sys, wave, numpy as np
def load(p, sr=16000):
    w = wave.open(p); n = w.getnchannels(); r = w.getframerate()
    a = np.frombuffer(w.readframes(w.getnframes()), '<i2').astype(float).reshape(-1, n).mean(1)
    t = np.arange(0, len(a) / r, 1 / sr); a = np.interp(t, np.arange(len(a)) / r, a)
    if not np.abs(a).max(): return a[:0]
    m = np.abs(a) > 0.02 * np.abs(a).max(); i = np.nonzero(m)[0]
    return a[i[0]:i[-1] + 1]
def sim(a, b):
    if len(a) == 0 or len(b) == 0: return 0.0
    n = 1 << int(np.ceil(np.log2(len(a) + len(b))))
    c = np.fft.irfft(np.fft.rfft(a, n) * np.conj(np.fft.rfft(b, n)), n)
    return float(c.max() / np.sqrt((a @ a) * (b @ b)))
d = sys.argv[1]
for pr in sys.argv[2:]:
    x, y = pr.split(':')
    a, b = load(f'{d}/u_{x}.wav'), load(f'{d}/u_{y}.wav')
    print(f'{x:>4} {len(a)/16000:5.2f}s  {y:>4} {len(b)/16000:5.2f}s  sim {sim(a, b):.3f}')
