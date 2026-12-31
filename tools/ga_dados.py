#!/usr/bin/env python3
"""Leitura dos formatos de dados de Golden Axe (goldnaxe, Sega System 16B) direto da ROM.

Todos os formatos abaixo foram obtidos lendo o codigo 68000 que os consome; o endereco da rotina
esta indicado em cada funcao. Nada aqui depende de captura em emulador.
"""
import struct
import numpy as np
from s16_romset import load_set
from s16_gfx import System16B

N_QUADROS = 1177            # entradas validas na tabela $61320
TAB_QUADROS = 0x61320
TAB_PALETAS = 0x37E04       # 28 bytes por paleta, pens 1-14
COPIA_ANTIGA = (0x50000, 0x5F000)   # trecho com codigo repetido de outra montagem, nunca executado


# listas de quadros sem contador: endereco -> (bytes por passo, passos)
LISTAS = {0x81C4: (2, 5), 0x81CE: (2, 5), 0x8FA6: (4, 16)}


class Rom:
    def __init__(self):
        self.spec, self.reg = load_set()
        self.p = self.reg['maincpu']
        self.spr = self.reg['sprites']
        self.z = self.reg['soundcpu']
        self.s16 = System16B(self.reg)

    # ------------------------------------------------------------------ acesso
    def b(self, a): return self.p[a]
    def sb(self, a): return struct.unpack_from('>b', self.p, a)[0]
    def w(self, a): return struct.unpack_from('>H', self.p, a)[0]
    def sw(self, a): return struct.unpack_from('>h', self.p, a)[0]
    def l(self, a): return struct.unpack_from('>I', self.p, a)[0]

    # ------------------------------------------------------------------ quadros de sprite ($42C6)
    def quadro_info(self, n):
        """(cabecalho, endereco na regiao de sprites, altura-1, pitch em bytes)"""
        e = TAB_QUADROS + n * 6
        cab = TAB_QUADROS + self.w(e)
        return cab, self.l(e + 2), self.b(cab), self.b(cab + 1)

    def quadro(self, n):
        """matriz (altura, largura) uint8 com pens 0-15; 0 = transparente"""
        _, end, h, pitch = self.quadro_info(n)
        if not pitch or not h:
            return np.zeros((1, 1), np.uint8)
        ini = end + pitch
        raw = self.spr[ini:ini + h * pitch]
        a = np.zeros((h, pitch * 2), np.uint8)
        v = np.frombuffer(raw, np.uint8)
        v = np.pad(v, (0, h * pitch - len(v))).reshape(h, pitch)
        a[:, 0::2] = v >> 4
        a[:, 1::2] = v & 15
        # um word terminado em 15 encerra a linha no hardware
        fim = a[:, 3::4] == 15
        for y in np.nonzero(fim.any(axis=1))[0]:
            x = int(np.argmax(fim[y])) * 4 + 4
            a[y, x:] = 0
        a[a == 15] = 0
        return a

    # ------------------------------------------------------------------ paletas
    @staticmethod
    def rgb(words):
        return System16B.rgb555_to_rgb888(System16B.palette_rgb555(np.asarray(words, np.uint16)))

    def paleta_sprite(self, i):
        """16 cores RGB; pens 0 e 15 nao sao usados ($400E)"""
        ws = [0] + [self.w(TAB_PALETAS + i * 28 + 2 * k) for k in range(14)] + [0]
        return self.rgb(ws)

    # ------------------------------------------------------------------ scripts de animacao
    def script(self, a, tam):
        """tam 12: interpretador $BD66 (com caixas); tam 8: $BE34 (simples). None se invalido."""
        if a & 1 or a + 2 > len(self.p):
            return None
        if tam in (2, 4):      # listas de quadros sem contador, lidas direto pelo manipulador ($7F7A e $871E)
            return [dict(dur=4 if tam == 2 else 2, flags=0 if tam == 2 else self.b(a + 4 * i + 2) & 3, dx=0, dy=0, quadro=self.w(a + tam * i)) for i in range(LISTAS[a][1])]
        n = self.w(a)
        if not 1 <= n <= 80 or a + 2 + n * tam > len(self.p):
            return None
        out = []
        for i in range(n):
            p = a + 2 + i * tam
            r = dict(dur=self.b(p), flags=self.b(p + 1), dx=self.sw(p + 2), dy=self.sw(p + 4), quadro=self.w(p + tam - 2))
            if tam == 12:
                r['caixa'] = [self.sb(p + 6 + k) for k in range(4)]
            if r['dur'] == 0 or r['flags'] > 3 or abs(r['dx']) > 200 or abs(r['dy']) > 260 or r['quadro'] >= N_QUADROS:
                return None
            out.append(r)
        return out

    def acoplado(self, a, n):
        """lista do objeto acoplado (arma, montaria) depois de um script de 12 bytes ($BEBE)"""
        p = a + 2 + n * 12
        if p + 4 * n > len(self.p) or self.w(p) == 0xFFFF:
            return None
        out = []
        for i in range(n):
            q = self.w(p + 4 * i)
            if q & 0x7FFF >= N_QUADROS:
                return None
            out.append(dict(quadro=q & 0x7FFF, flip=q >> 15, dx=self.sb(p + 4 * i + 2), dy=self.sb(p + 4 * i + 3)))
        return out

    # ------------------------------------------------------------------ tilemaps
    def rle_alto(self, a, n):
        """pares (contagem-1, valor)"""
        o = bytearray()
        while len(o) < n:
            o += bytes([self.b(a + 1)]) * (self.b(a) + 1); a += 2
        return bytes(o[:n]), a

    def rle_zero(self, a, n):
        """literal; 0 e' seguido da contagem-1 de zeros"""
        o = bytearray()
        while len(o) < n:
            v = self.b(a); a += 1
            if v:
                o.append(v)
            else:
                o += bytes(self.b(a) + 1); a += 1
        return bytes(o[:n]), a

    def fase_tilemap(self, fase):
        """($1FCE) devolve tile RAM (0x10000 bytes) com as duas camadas de 0x3000 palavras"""
        a = 0x40000 + self.l(0x40000 + 4 * fase)
        ini = a
        n = 0x3000
        ram = bytearray(0x10000)
        fl = []
        for _ in range(2):
            d, a = self.rle_alto(a, n); fl.append(d)
        for _ in range(2):
            d, a = self.rle_zero(a, n); fl.append(d)
        return ini, a, fl

    def bloco(self, a, ram, base=0):
        """bloco estatico: offset.w, linhas-1.w, colunas-1.w, dados.w; passo de linha 0x80 ($36484)"""
        off, lin, col = self.w(a), self.w(a + 2), self.w(a + 4)
        a += 6
        for y in range(lin + 1):
            for x in range(col + 1):
                struct.pack_into('>H', ram, base + off + y * 0x80 + x * 2, self.w(a)); a += 2
        return a, (off, lin + 1, col + 1)


def pinta(px, pal):
    """indices -> RGBA (pen 0 transparente)"""
    out = np.zeros(px.shape + (4,), np.uint8)
    out[..., :3] = pal[px]
    out[..., 3] = np.where(px > 0, 255, 0)
    return out
