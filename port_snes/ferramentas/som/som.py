#!/usr/bin/env python3
"""Monta todo o som da ROM de SNES: programa do SPC700, efeitos em BRR e musicas.
gera() devolve [(endereco SNES, bytes)] e e' chamado por compila.py."""
import csv, os, struct, subprocess, sys, wave, warnings
import numpy as np
AQUI = os.path.dirname(os.path.abspath(__file__)); BASE = os.path.dirname(os.path.dirname(AQUI)); RAIZ = os.path.dirname(BASE); SOM = RAIZ + '/extraido/07_som/'
sys.path.insert(0, AQUI); warnings.filterwarnings('ignore')
from sequencia import ESC, musica
from amostra import OBJ, codifica
import amostra
BIN = RAIZ + '/lib/devkitsnes/bin/'
EFE, BMUS, ANEL = 0x1800, 0x7F00, 340                                    # efeitos residentes, musica, blocos do anel de fluxo
SOMT, BSPC = 0xF48000, 0xF50000                                          # tabela de comandos ($40-$CF, 16 bytes cada) e imagem inicial da ARAM
BANCOS = [0xF6, 0xF7, 0xF8, 0xF9, 0xFA, 0xFB, 0xFC, 0xFD, 0xFE, 0xFF, 0xC5, 0xC6, 0xC7]
RESID = [0x90, 0x91, 0x93, 0x94, 0x95, 0x97, 0x98, 0xA0, 0xA1, 0xA2, 0xA6, 0xBE, 0xA4, 0xAA, 0x54, 0x47, 0x48, 0x4C]
MAGIA = set(range(0xB0, 0xBD)) | set(range(0x4D, 0x53))
GANHO_YM = 0.43                                                          # ganho do YM2151 na gravacao do MAME


def sinc(x, fr, fs, n):
    a = amostra.FY; amostra.FY = fr
    try: return amostra.reamostra(x, fs, n, min(0.46 * fs, 0.48 * fr))
    finally: amostra.FY = a


def efeito(c, pico, fsmin, fsmax):
    """comando -> (BRR, taxa, volume)"""
    arq = SOM + (f'efeitos_fm/{c:02X}.wav' if c >= 0x80 else f'amostras_adpcm/{c:02X}_decodificada_da_rom.wav')
    w = wave.open(arq); fr = w.getframerate(); x = np.frombuffer(w.readframes(w.getnframes()), '<i2').reshape(-1, w.getnchannels()).astype(float).mean(1)
    k = np.nonzero(abs(x) > abs(x).max() * 0.015)[0]; x = x[max(0, k[0] - fr // 500):k[-1] + 1]; x = x - x.mean() if c < 0x80 else x
    X = abs(np.fft.rfft(x)) ** 2; f = np.searchsorted(np.cumsum(X) / X.sum(), .96) * fr / len(x)
    fs = float(np.clip(f * 2.3, fsmin, min(fsmax, fr))); n = int(len(x) * fs / fr / 16 + 1) * 16; y = sinc(x, fr, fs, n)
    m = min(200, n // 6); y[-m:] *= np.linspace(1, 0, m); b, _ = codifica(y * 29000 / abs(y).max())
    return b, fs, max(1, min(127, round(pico / GANHO_YM * ESC)))


def umamusica(c):
    m = musica(f'{c:02x}', BMUS); return {k: m[k] for k in ('dir', 'corpo')}


def gera():
    pico = {int(l['comando'][1:], 16): float(l['pico'] or 0) for l in csv.DictReader(open(SOM + 'comandos.csv'))}
    open(OBJ + '/tabalt.bin', 'wb').write(b''.join(struct.pack('<H', min(0x3FFF, round(0x2000 * 2 ** (i / 384)))) for i in range(384)))
    r = subprocess.run([BIN + 'wla-spc700', '-D', f'EFEITOS={EFE}', '-I', OBJ, '-o', OBJ + '/spc.o', BASE + '/fonte/som_spc.asm'], capture_output=True, text=True, cwd=OBJ)
    if r.returncode: sys.exit(r.stdout + r.stderr)
    open(OBJ + '/spclink', 'w').write('[objects]\nspc.o\n'); subprocess.run([BIN + 'wlalink', OBJ + '/spclink', OBJ + '/spc.bin'], check=True, cwd=OBJ)
    A = bytearray(0x10000); A[0x300:0xB00] = open(OBJ + '/spc.bin', 'rb').read()[:0x800]
    T = bytearray(16 * 0x90); livre = {b: 0 for b in BANCOS}; blocos = []

    def poe(x):
        for b in BANCOS:
            if livre[b] + len(x) <= 0x10000: a = b << 16 | livre[b]; livre[b] += len(x); blocos.append((a, bytes(x))); return a
        sys.exit('sem espaco para o som')
    struct.pack_into('<HH', A, 0x200, 0xC00, 0xC00)
    a = EFE + 4 * len(RESID)
    for i, c in enumerate(RESID):
        b, fs, v = efeito(c, pico[c], 6000, 9000); struct.pack_into('<HH', A, 0x204 + 4 * i, a, a); struct.pack_into('<BBH', A, EFE + 4 * i, i + 1, v, round(fs / 32000 * 4096))
        A[a:a + len(b)] = b; a += len(b); T[(c - 0x40) * 16:(c - 0x40) * 16 + 2] = bytes((1, i))
    print('ARAM: efeitos residentes', len(RESID), 'ate', hex(a)); assert a <= BMUS, hex(a); assert len(RESID) < 24
    ML = {}
    from multiprocessing import Pool
    with Pool() as p: ms = p.map(umamusica, range(0xC0, 0xCD), 1)
    for c, m in zip(range(0xC0, 0xCD), ms):
        d, x = m['dir'], m['corpo']; d += bytes(-len(d) % 3); x += bytes(-len(x) % 3)
        assert BMUS + len(x) <= 0xFFC0 and 0x260 + len(d) <= 0x300, (hex(c), len(x), len(d)); ML[c] = (d, x)
    for c in sorted(ML, key=lambda c: -len(ML[c][1])):
        d, x = ML[c]; e = poe(d + x); struct.pack_into('<BBHHH', T, (c - 0x40) * 16, 3, e >> 16, e & 0xFFFF, len(d) // 3, len(x) // 3)
    for c in sorted(pico):
        if c in RESID or not (c < 0x80 or 0x90 <= c < 0xC0): continue
        b, fs, v = efeito(c, pico[c], 6500, 9500)
        if (len(b) // 9 - 1) % ANEL == ANEL - 1: b = b[:-9] + bytes([b[-9] & ~3]) + b[-8:] + bytes([1] + [0] * 8)
        e = poe(b); struct.pack_into('<BBHHHHBB', T, (c - 0x40) * 16, 2, e >> 16, e & 0xFFFF, len(b) // 9, round(fs / 16 / 60.0988 * 256), round(fs / 32000 * 4096), v, 2 if c in MAGIA else 1)
    print('ROM do som:', sum(livre.values()) >> 10, 'KB')
    return blocos + [(SOMT, bytes(T)), (BSPC, bytes(A[0x200:(BMUS + 1) & ~1]))]


if __name__ == '__main__':
    import pickle; pickle.dump(gera(), open(OBJ + '/som.pkl', 'wb'))
