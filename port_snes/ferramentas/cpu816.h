/* Interpretador de 65816 no papel do SA-1: usado so para verificar a traducao (nao vai para a ROM).
   Conta ciclos de 10,74 MHz: 1 por acesso a ROM/I-RAM, 2 por byte de BW-RAM. */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
typedef uint8_t u8; typedef uint16_t u16; typedef uint32_t u32; typedef uint64_t u64;
static u8 *ROMS, BW[0x40000], IR[0x800];
static u16 rA, rX, rY, rS = 0x7FF, rD, rPC; static u8 rPB, rDB, fN, fV, fM, fXf, fDd, fI, fZ, fC; static u64 cic; static int parado;
static u8 (*io_le)(u16); static void (*io_gr)(u16, u8);

static u8 *onde(u32 a, int *c) {
    u8 b = a >> 16; u16 o = a; *c = 1;
    if (b >= 0xC0) return ROMS + (a & 0x3FFFFF);
    if (b >= 0x40 && b < 0x50) { *c = 2; return BW + (a & 0x3FFFF); }
    b &= 0x7F;
    if (b < 0x40) {
        if (o >= 0x8000) return ROMS + ((u32)b << 15 | (o & 0x7FFF));
        if (o < 0x800) return IR + o;
        if (o >= 0x3000 && o < 0x3800) return IR + (o - 0x3000);
        if (o >= 0x6000) { *c = 2; return BW + (o - 0x6000); }
    }
    return 0;
}
static inline u8 rd(u32 a) { int c; u8 *p = onde(a & 0xFFFFFF, &c); cic += c; if (p) return *p; if (io_le) return io_le(a); return 0; }
static void (*espia)(u32 a, u8 v);
static inline void wr(u32 a, u8 v) {
    int c; u8 *p = onde(a & 0xFFFFFF, &c); cic += c;
    if (!p) { if (io_gr) io_gr(a, v); return; }
    if (p >= ROMS && p < ROMS + 0x400000) return;
    if (espia) espia(a, v);
    *p = v;
}
static inline u8 fe(void) { return rd((u32)rPB << 16 | rPC++); }
static inline u16 fe2(void) { u16 v = fe(); return v | fe() << 8; }
static inline void ph(u8 v) { wr(rS, v); rS--; }
static inline u8 pl(void) { rS++; return rd(rS); }
static u8 getp(void) { return fN << 7 | fV << 6 | fM << 5 | fXf << 4 | fDd << 3 | fI << 2 | fZ << 1 | fC; }
static void setp(u8 p) { fN = p >> 7; fV = p >> 6 & 1; fM = p >> 5 & 1; fXf = p >> 4 & 1; fDd = p >> 3 & 1; fI = p >> 2 & 1; fZ = p >> 1 & 1; fC = p & 1; if (fXf) { rX &= 255; rY &= 255; } }
static inline void nz(u16 v, int b) { if (b) { fN = v >> 7 & 1; fZ = !(v & 255); } else { fN = v >> 15; fZ = !v; } }
/* faixa: endereco efetivo; w0 = enrola no banco 0 */
static u32 ea; static int ew;
static inline u16 ldm(int b) { u16 v = rd(ea); if (!b) v |= rd(ew ? (u16)(ea + 1) : ea + 1) << 8; return v; }
static inline void stm(u16 v, int b) { wr(ea, v); if (!b) wr(ew ? (u16)(ea + 1) : ea + 1, v >> 8); }
static void modo(int m) {
    u16 t; u8 d; ew = 0;
    switch (m) {
    case 0: d = fe(); ea = (u16)(rD + d); if (rD & 255) cic++; ew = 1; break;                            /* dp */
    case 1: ea = (u32)rDB << 16 | fe2(); break;                                                          /* abs */
    case 2: t = fe2(); ea = (((u32)rDB << 16 | t) + rX) & 0xFFFFFF; cic++; break;                        /* abs,x */
    case 3: t = fe2(); ea = (((u32)rDB << 16 | t) + rY) & 0xFFFFFF; cic++; break;                        /* abs,y */
    case 4: t = fe2(); ea = (u32)fe() << 16 | t; break;                                                  /* long */
    case 5: t = fe2(); ea = (((u32)fe() << 16 | t) + rX) & 0xFFFFFF; break;                              /* long,x */
    case 6: case 7: d = fe(); { u16 q = rD + d; u32 v = rd(q); v |= rd((u16)(q + 1)) << 8; v |= (u32)rd((u16)(q + 2)) << 16; ea = (v + (m == 7 ? rY : 0)) & 0xFFFFFF; } break; /* [dp] [dp],y */
    case 8: d = fe(); ea = (u16)(rS + d); cic++; ew = 1; break;                                          /* sr */
    case 9: d = fe(); ea = (u16)(rD + d + rX); cic++; ew = 1; break;                                     /* dp,x */
    case 10: d = fe(); ea = (u16)(rD + d + rY); cic++; ew = 1; break;                                    /* dp,y */
    case 11: d = fe(); { u16 q = rD + d; u16 v = rd(q); v |= rd((u16)(q + 1)) << 8; ea = (u32)rDB << 16 | v; } break; /* (dp) */
    case 12: d = fe(); { u16 q = rD + d; u16 v = rd(q); v |= rd((u16)(q + 1)) << 8; ea = (((u32)rDB << 16 | v) + rY) & 0xFFFFFF; cic++; } break; /* (dp),y */
    }
}
static void adc(u16 v, int b) {
    if (fDd) { /* decimal */
        u32 r = 0, a = b ? rA & 255 : rA; int c = fC, n = b ? 2 : 4;
        for (int i = 0; i < n; i++) { int x = (a >> 4 * i & 15) + (v >> 4 * i & 15) + c; c = x > 9; if (c) x -= 10; r |= (u32)(x & 15) << 4 * i; }
        fC = c; if (b) rA = (rA & 0xFF00) | r; else rA = r; nz(r, b); return;
    }
    if (b) { u16 a = rA & 255, r = a + (v & 255) + fC; fC = r > 255; fV = (~(a ^ v) & (a ^ r)) >> 7 & 1; rA = (rA & 0xFF00) | (r & 255); nz(r, 1); }
    else { u32 r = (u32)rA + v + fC; fC = r > 65535; fV = (~(rA ^ v) & (rA ^ r)) >> 15 & 1; rA = r; nz(rA, 0); }
}
static void sbc(u16 v, int b) {
    if (fDd) {
        u32 r = 0, a = b ? rA & 255 : rA; int c = fC, n = b ? 2 : 4;
        for (int i = 0; i < n; i++) { int x = (int)(a >> 4 * i & 15) - (int)(v >> 4 * i & 15) - !c; c = x >= 0; if (!c) x += 10; r |= (u32)(x & 15) << 4 * i; }
        fC = c; if (b) rA = (rA & 0xFF00) | r; else rA = r; nz(r, b); return;
    }
    adc(~v, b);
}
static void alu(int g, u16 v) {
    int b = fM;
    switch (g) {
    case 0: rA = b ? (rA | (v & 255)) : rA | v; nz(rA, b); break;
    case 1: rA = b ? (rA & (v | 0xFF00)) : rA & v; nz(rA, b); break;
    case 2: rA = b ? (rA ^ (v & 255)) : rA ^ v; nz(rA, b); break;
    case 3: adc(v, b); break;
    case 5: rA = b ? (rA & 0xFF00) | (v & 255) : v; nz(rA, b); break;
    case 6: { u16 a = b ? rA & 255 : rA; v = b ? v & 255 : v; fC = a >= v; nz(a - v, b); } break;
    case 7: sbc(v, b); break;
    }
}
static u16 rmw(int k, u16 v, int b) {
    u16 t = b ? 0x80 : 0x8000, c;
    switch (k) {
    case 0: fC = !!(v & t); v <<= 1; break;
    case 1: c = fC; fC = !!(v & t); v = v << 1 | c; break;
    case 2: if (b) v &= 255; fC = v & 1; v >>= 1; break;
    case 3: if (b) v &= 255; c = fC; fC = v & 1; v = v >> 1 | (c ? t : 0); break;
    case 6: v--; break;
    case 7: v++; break;
    }
    nz(v, b); return v;
}
static void ilegal(u8 op) { fprintf(stderr, "opcode %02x em %02x:%04x\n", op, rPB, (u16)(rPC - 1)); parado = 2; }
static void salto(int c) { int8_t d = fe(); if (c) { rPC += d; cic++; } }
static void compr(u16 r, u16 v, int b) { if (b) { r &= 255; v &= 255; } fC = r >= v; nz(r - v, b); }
static u16 imed(int b) { return b ? fe() : fe2(); }
#define SA(v) do { u16 q_ = (v); if (fM) rA = (rA & 0xFF00) | (q_ & 255); else rA = q_; nz(rA, fM); } while (0)
#define SX(r, v) do { u16 q_ = (v); r = fXf ? q_ & 255 : q_; nz(r, fXf); } while (0)
static void passo(void) {
    u8 op = fe(), l = op & 0x1F; int g = op >> 5; u16 t; static const int8_t MA[32] = {[0x03] = 8, [0x05] = 0, [0x07] = 6, [0x0D] = 1, [0x0F] = 4, [0x11] = 12, [0x12] = 11, [0x15] = 9, [0x17] = 7, [0x19] = 3, [0x1D] = 2, [0x1F] = 5};
    if (l == 9 && op != 0x89) { alu(g, imed(fM)); return; }
    if (l == 3 || l == 5 || l == 7 || l == 13 || l == 15 || l == 0x11 || l == 0x12 || l == 0x15 || l == 0x17 || l == 0x19 || l == 0x1D || l == 0x1F) {
        modo(MA[l]);
        if (g == 4) stm(rA, fM); else alu(g, ldm(fM));
        return;
    }
    switch (op) {
    case 0x0A: rA = fM ? (rA & 0xFF00) | (rmw(0, rA, 1) & 255) : rmw(0, rA, 0); cic++; break;
    case 0x2A: rA = fM ? (rA & 0xFF00) | (rmw(1, rA, 1) & 255) : rmw(1, rA, 0); cic++; break;
    case 0x4A: rA = fM ? (rA & 0xFF00) | (rmw(2, rA, 1) & 255) : rmw(2, rA, 0); cic++; break;
    case 0x6A: rA = fM ? (rA & 0xFF00) | (rmw(3, rA, 1) & 255) : rmw(3, rA, 0); cic++; break;
    case 0x3A: rA = fM ? (rA & 0xFF00) | (rmw(6, rA, 1) & 255) : rmw(6, rA, 0); cic++; break;
    case 0x1A: rA = fM ? (rA & 0xFF00) | (rmw(7, rA, 1) & 255) : rmw(7, rA, 0); cic++; break;
    case 0x06: case 0x26: case 0x46: case 0x66: case 0xC6: case 0xE6: modo(0); goto r;
    case 0x0E: case 0x2E: case 0x4E: case 0x6E: case 0xCE: case 0xEE: modo(1); goto r;
    case 0x16: case 0x36: case 0x56: case 0x76: case 0xD6: case 0xF6: modo(9); goto r;
    case 0x1E: case 0x3E: case 0x5E: case 0x7E: case 0xDE: case 0xFE: modo(2);
    r: t = ldm(fM); t = rmw(g, t, fM); cic++; stm(t, fM); break;
    case 0x64: modo(0); stm(0, fM); break; case 0x74: modo(9); stm(0, fM); break; case 0x9C: modo(1); stm(0, fM); break; case 0x9E: modo(2); stm(0, fM); break;
    case 0x89: t = imed(fM); fZ = !((rA & t) & (fM ? 0xFF : 0xFFFF)); break;
    case 0x24: modo(0); goto bi; case 0x2C: modo(1); goto bi; case 0x34: modo(9); goto bi; case 0x3C: modo(2);
    bi: t = ldm(fM); fZ = !((rA & t) & (fM ? 0xFF : 0xFFFF)); fN = t >> (fM ? 7 : 15) & 1; fV = t >> (fM ? 6 : 14) & 1; break;
    case 0x04: modo(0); goto tsb; case 0x0C: modo(1); tsb: t = ldm(fM); fZ = !((rA & t) & (fM ? 0xFF : 0xFFFF)); cic++; stm(t | rA, fM); break;
    case 0x14: modo(0); goto trb; case 0x1C: modo(1); trb: t = ldm(fM); fZ = !((rA & t) & (fM ? 0xFF : 0xFFFF)); cic++; stm(t & ~rA, fM); break;
    case 0xA2: SX(rX, imed(fXf)); break; case 0xA0: SX(rY, imed(fXf)); break;
    case 0xA6: modo(0); SX(rX, ldm(fXf)); break; case 0xAE: modo(1); SX(rX, ldm(fXf)); break; case 0xBE: modo(3); SX(rX, ldm(fXf)); break; case 0xB6: modo(10); SX(rX, ldm(fXf)); break;
    case 0xA4: modo(0); SX(rY, ldm(fXf)); break; case 0xAC: modo(1); SX(rY, ldm(fXf)); break; case 0xBC: modo(2); SX(rY, ldm(fXf)); break; case 0xB4: modo(9); SX(rY, ldm(fXf)); break;
    case 0x86: modo(0); stm(rX, fXf); break; case 0x8E: modo(1); stm(rX, fXf); break; case 0x96: modo(10); stm(rX, fXf); break;
    case 0x84: modo(0); stm(rY, fXf); break; case 0x8C: modo(1); stm(rY, fXf); break; case 0x94: modo(9); stm(rY, fXf); break;
    case 0xE0: compr(rX, imed(fXf), fXf); break; case 0xE4: modo(0); compr(rX, ldm(fXf), fXf); break; case 0xEC: modo(1); compr(rX, ldm(fXf), fXf); break;
    case 0xC0: compr(rY, imed(fXf), fXf); break; case 0xC4: modo(0); compr(rY, ldm(fXf), fXf); break; case 0xCC: modo(1); compr(rY, ldm(fXf), fXf); break;
    case 0xAA: SX(rX, rA); cic++; break; case 0xA8: SX(rY, rA); cic++; break; case 0x8A: SA(rX); cic++; break; case 0x98: SA(rY); cic++; break;
    case 0x9B: SX(rY, rX); cic++; break; case 0xBB: SX(rX, rY); cic++; break; case 0x9A: rS = rX; cic++; break; case 0xBA: SX(rX, rS); cic++; break;
    case 0xE8: SX(rX, rX + 1); cic++; break; case 0xC8: SX(rY, rY + 1); cic++; break; case 0xCA: SX(rX, rX - 1); cic++; break; case 0x88: SX(rY, rY - 1); cic++; break;
    case 0x18: fC = 0; cic++; break; case 0x38: fC = 1; cic++; break; case 0xB8: fV = 0; cic++; break; case 0xD8: fDd = 0; cic++; break; case 0xF8: fDd = 1; cic++; break; case 0x58: fI = 0; cic++; break; case 0x78: fI = 1; cic++; break;
    case 0xEB: rA = rA >> 8 | rA << 8; nz(rA, 1); cic += 2; break;
    case 0x5B: rD = rA; nz(rD, 0); cic++; break; case 0x7B: rA = rD; nz(rA, 0); cic++; break; case 0x1B: rS = rA; cic++; break; case 0x3B: rA = rS; nz(rA, 0); cic++; break;
    case 0x48: if (!fM) ph(rA >> 8); ph(rA); cic++; break; case 0x68: t = pl(); if (!fM) t |= pl() << 8; SA(t); cic += 2; break;
    case 0xDA: if (!fXf) ph(rX >> 8); ph(rX); cic++; break; case 0xFA: t = pl(); if (!fXf) t |= pl() << 8; SX(rX, t); cic += 2; break;
    case 0x5A: if (!fXf) ph(rY >> 8); ph(rY); cic++; break; case 0x7A: t = pl(); if (!fXf) t |= pl() << 8; SX(rY, t); cic += 2; break;
    case 0x08: ph(getp()); cic++; break; case 0x28: setp(pl()); cic += 2; break;
    case 0x8B: ph(rDB); cic++; break; case 0xAB: rDB = pl(); nz(rDB, 1); cic += 2; break; case 0x4B: ph(rPB); cic++; break;
    case 0x0B: ph(rD >> 8); ph(rD); cic++; break; case 0x2B: rD = pl(); rD |= pl() << 8; nz(rD, 0); cic += 2; break;
    case 0xF4: t = fe2(); ph(t >> 8); ph(t); break;
    case 0xC2: setp(getp() & ~fe()); cic++; break; case 0xE2: setp(getp() | fe()); cic++; break;
    case 0x10: salto(!fN); break; case 0x30: salto(fN); break; case 0x50: salto(!fV); break; case 0x70: salto(fV); break;
    case 0x90: salto(!fC); break; case 0xB0: salto(fC); break; case 0xD0: salto(!fZ); break; case 0xF0: salto(fZ); break; case 0x80: salto(1); break;
    case 0x82: t = fe2(); rPC += t; cic++; break;
    case 0x4C: rPC = fe2(); break; case 0x5C: t = fe2(); rPB = fe(); rPC = t; break;
    case 0xDC: t = fe2(); { u16 p = rd(t); p |= rd((u16)(t + 1)) << 8; rPB = rd((u16)(t + 2)); rPC = p; } break;
    case 0x6C: t = fe2(); { u16 p = rd(t); p |= rd((u16)(t + 1)) << 8; rPC = p; } break;
    case 0x7C: t = fe2() + rX; { u16 p = rd((u32)rPB << 16 | t); p |= rd((u32)rPB << 16 | (u16)(t + 1)) << 8; rPC = p; cic++; } break;
    case 0xFC: t = fe2() + rX; { u16 p = rd((u32)rPB << 16 | t); p |= rd((u32)rPB << 16 | (u16)(t + 1)) << 8; ph((rPC - 1) >> 8); ph(rPC - 1); rPC = p; cic++; } break;
    case 0x20: t = fe2(); ph((rPC - 1) >> 8); ph(rPC - 1); rPC = t; cic++; break;
    case 0x22: t = fe2(); { u8 b = fe(); ph(rPB); ph((rPC - 1) >> 8); ph(rPC - 1); rPB = b; rPC = t; cic++; } break;
    case 0x60: t = pl(); t |= pl() << 8; rPC = t + 1; cic += 3; break;
    case 0x6B: t = pl(); t |= pl() << 8; rPB = pl(); rPC = t + 1; cic += 2; break;
    case 0x54: case 0x44: { u8 d = fe(), s = fe(); rDB = d; do { wr((u32)d << 16 | rY, rd((u32)s << 16 | rX)); cic += 5; if (op == 0x54) rX++, rY++; else rX--, rY--; } while (rA--); } break;
    case 0xFB: cic++; break; case 0xEA: cic++; break; case 0xCB: parado = 3; break; case 0xDB: parado = 1; break; case 0x42: fe(); break;
    default: ilegal(op);
    }
}
