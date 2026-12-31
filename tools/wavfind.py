#!/usr/bin/env python3
"""(USF2 SNDE) find usf2 renders (snde-work/wav/u_<ID>.wav) in a recording: normalized cross-correlation (16 kHz mono)
-> the best time (s) and score per id. usage: wavfind.py <rec.wav> ID[@expected_s] ..."""
import sys, wave
import numpy as np
def load(p, sr=16000):
    w = wave.open(p); r = w.getframerate()
    a = np.frombuffer(w.readframes(w.getnframes()), '<i2').astype(float).reshape(-1, w.getnchannels()).mean(1)
    t = np.arange(0, len(a) / r, 1 / sr); return np.interp(t, np.arange(len(a)) / r, a)
T = load(sys.argv[1])
print(f'{sys.argv[1]}: {len(T) / 16000:.2f} s')
for arg in sys.argv[2:]:
    uid = arg.split('@')[0]
    A = load(f'@@ROOT@@/inputs/mnt/data/sfc-usf2-front/snde-work/wav/u_{uid}.wav')
    pk = np.abs(A).max(); i = np.nonzero(np.abs(A) > 0.02 * pk)[0]; A = A[i[0]:i[-1]]
    n = 1 << int(np.ceil(np.log2(len(T) + len(A))))
    c = np.fft.irfft(np.fft.rfft(T, n) * np.conj(np.fft.rfft(A, n)), n)[:len(T) - len(A)]
    e = np.sqrt(np.convolve(T * T, np.ones(len(A)), 'valid')[:len(c)] + 1e-9)
    cc = c / e / np.sqrt(A @ A)
    k = int(cc.argmax())
    print(f'  {uid:5s} best at {k / 16000:7.2f} s  corr {cc[k]:.3f}')
