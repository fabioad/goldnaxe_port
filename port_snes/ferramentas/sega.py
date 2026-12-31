#!/usr/bin/env python3
"""Tela da SEGA, no lugar do aviso do FBI: o logotipo fica parado e so' as cores mudam, a 30 imagens por segundo, com o jingle.

Uso: sega.py video.mp4 jingle.wav      refaz dados/sega.npz (pede ffmpeg e gcc); a montagem da ROM so' le esse arquivo

  logo   224 x 256, 0 (fundo) a 7 (letra): quanto cada ponto tem da cor da letra
  cores  por imagem: cor do fundo e cor da letra, 5 bits por componente
  brr    jingle sem os silencios; fs = taxa, ini = quadro (de 60 por segundo) em que ele comeca"""
import ctypes, os, struct, subprocess, sys, tempfile, wave
import numpy as np
AQUI = os.path.dirname(os.path.abspath(__file__)); DADOS = AQUI + '/../dados/sega.npz'
COMANDO, BRR, FS, VOLUME = 0xCF, 0xCBC000, 12000, 0x60                   # comando de som sem uso no original; fim da ROM do 68000, so' FF
CALA, CARGA = 0xCE, 54                                                   # comando que para a musica; quadros que a carga da musica da atracao leva
SOMT, NANEL = 0xF48000, 340                                              # tabela de comandos e anel do fluxo: ver fonte/som.asm
TILE0, NTILES, PAG, COL = 0xD00, 0xC0, 0, 24                             # tiles do brasao (paletas $34 a $36); a tela comeca na coluna 24 do mapa
JANELA, APAGA, SOBRA = 32, 15, 8                                         # primeiro ponto visivel; imagens em que a tela escurece; quadros pretos no fim


def dados(): return np.load(DADOS)


def cor16(c): r, g, b = (int(x) for x in c); return r >> 1 | g >> 1 << 4 | b >> 1 << 8 | (r & 1) << 12 | (g & 1) << 13 | (b & 1) << 14


def tela(bloco, R, p, T, palavras):
    """troca o brasao pelo logotipo: tiles em T e os dois blocos de $652FE em p"""
    a = 0x652FE; o, m, d, a2 = bloco(R, a); fim = bloco(R, a2)[3]
    L = dados()['logo']; ys, xs = np.nonzero(L); y0, y1, x0, x1 = ys.min() // 8, ys.max() // 8 + 1, xs.min() // 8, xs.max() // 8 + 1
    P = L[y0 * 8:y1 * 8, x0 * 8:x1 * 8].reshape(y1 - y0, 8, x1 - x0, 8).transpose(0, 2, 1, 3); N = np.zeros(P.shape[:2], int); feitos = {}
    for i, _ in np.ndenumerate(N):
        k = P[i].tobytes()
        if k not in feitos: feitos[k] = TILE0 + len(feitos); assert len(feitos) <= NTILES; T[feitos[k]] = P[i]
        N[i] = feitos[k]
    desl = lambda l, c: PAG << 12 | l * 128 + 2 * (COL + JANELA // 8 + c); v = [desl(y0, x0), N.shape[0] - 1, N.shape[1] - 1, *N.ravel(), desl(y0, x0), 0, 0, N[0, 0]]
    assert a + 2 * len(v) <= fim; palavras(p, a, v); print('tela da SEGA:', len(feitos), 'tiles,', N.shape)


def cores():
    """8 palavras por imagem: do fundo a' letra; no fim, tudo escurece"""
    C = dados()['cores'].astype(float); n = len(C); r = []
    for i, (f, l) in enumerate(C):
        k = min(1, (n - 1 - i) / (APAGA - 1)); r += [cor16(np.round((f + (l - f) * t / 7) * k)) for t in range(8)]
    return r


def quadros(): return 2 * len(dados()['cores'])


def som(R):
    """grava o jingle e a entrada dele na tabela de comandos"""
    D = dados(); b = D['brr'].tobytes(); n = len(b) // 9; fs = int(D['fs']); o = BRR & 0x3FFFFF
    assert set(R[o:o + len(b)]) == {255} and o + len(b) <= 0xC0000; R[o:o + len(b)] = b
    o = (SOMT & 0x3FFFFF) + 16 * (COMANDO - 0x40); assert R[o] == 0
    struct.pack_into('<BBHHHHBB', R, o, 2, BRR >> 16, BRR & 0xFFFF, n, round(fs / 16 / 60.0988 * 256), round(fs / 32000 * 4096), VOLUME, 2)
    o = (SOMT & 0x3FFFFF) + 16 * (CALA - 0x40); assert R[o] == 0; R[o] = 4


def extrai(video, jingle):
    r = subprocess.run(['ffmpeg', '-v', 'error', '-i', video, '-vf', 'scale=256:224:flags=area', '-f', 'rawvideo', '-pix_fmt', 'rgb24', '-'], capture_output=True, check=True).stdout
    F = np.frombuffer(r, np.uint8).reshape(-1, 224, 256, 3).astype(float); M = F[20:70].mean(0)
    f = np.median(M[:40].reshape(-1, 3), 0); e = np.linalg.norm(M - f, axis=-1); letra = np.median(M[e > .93 * e.max()], 0); v = letra - f
    t = np.clip(((M - f) @ v) / (v @ v), 0, 1); logo = np.round(t * 7).astype(np.uint8); cheio = logo == 7
    c = np.stack([np.stack([np.median(q[:40].reshape(-1, 3), 0), np.median(q[cheio], 0)]) for q in F]); c = np.round(c * 31 / 255).clip(0, 31).astype(np.uint8)
    w = wave.open(jingle); fr = w.getframerate(); assert w.getnchannels() == 1 and w.getsampwidth() == 2; x = np.frombuffer(w.readframes(w.getnframes()), '<i2').astype(float)
    k = np.nonzero(abs(x) > abs(x).max() * .01)[0]; i0 = max(0, k[0] - fr // 200); x = x[i0:k[-1] + 1]
    n = int(len(x) * FS / fr / 16 + 1) * 16; X = np.fft.rfft(np.pad(x, (0, fr))); g = np.fft.rfftfreq(len(x) + fr, 1 / fr); X[g > .47 * FS] = 0      # passa-baixas e nova taxa
    m = int(round((len(x) + fr) * FS / fr)); y = np.fft.irfft(X[:m // 2 + 1], m)[:n]; y[-200:] *= np.linspace(1, 0, 200); y *= 29000 / abs(y).max()
    with tempfile.TemporaryDirectory() as d:
        subprocess.check_call(['gcc', '-O2', '-shared', '-fPIC', AQUI + '/som/brr.c', '-o', d + '/brr.so']); lib = ctypes.CDLL(d + '/brr.so')
        s = np.round(y).astype(np.int16); b = np.zeros(n // 16 * 9, np.uint8); lib.brr(s.ctypes.data_as(ctypes.c_void_p), n, -1, b.ctypes.data_as(ctypes.c_void_p), 1)
    assert (n // 16 - 1) % NANEL != NANEL - 1                            # o ultimo bloco nao pode cair no fim do anel
    np.savez_compressed(DADOS, logo=logo, cores=c, brr=b, fs=FS, ini=round(i0 / fr * 60)); print(len(F), 'imagens, jingle', len(b), 'bytes, comeca no quadro', round(i0 / fr * 60)); print(c.reshape(-1, 6)[:14], c[-1])


if __name__ == '__main__': extrai(*sys.argv[1:3])
