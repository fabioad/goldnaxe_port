/* Verificador da traducao: executa o programa 68000 original (Unicorn) e o codigo 65816 traduzido em paralelo,
   com as mesmas entradas, e compara registradores a cada bloco e toda a RAM/video a cada quadro.
   uso: verifica maincpu.bin ga.sfc mapa.bin simbolos.txt quadros semente [fase] [personagem]                      */
#include <string.h>
#include <unicorn/unicorn.h>
#include "cpu816.h"

static uc_engine *uc; static u8 *R68, RAM[0x10000], TILE[0x10000], TXT[0x1000], PAL[0x1000], SPR[0x1000], PORT[0x4000], HW[0x20000], LIXO[0x1000];
static u32 *MAPA; static u8 *MASC_MUDO; static u32 *MASC;            /* por endereco SNES */
static u8 *LIDER;                                                    /* por endereco 68000: 1 = comparar */
typedef struct { u32 pc, r[15]; } Log;
#define NLOG 400000
static Log *L; static int nl, ncmp, parou, inst; static u64 tot68;
static int RID[16];
static u16 P1P2 = 0xFFFF; static u8 SVC = 0xFF;
static u32 *QUEM; static u32 ultimo;

static void hk(uc_engine *u, uint64_t a, uint32_t s, void *d) {
    inst++;
    if (inst > 3000000) { fprintf(stderr, "68000 preso em %x\n", (u32)a); parou = 2; uc_emu_stop(u); return; }
    if (a < 0x80000 && LIDER[a]) {
        if (nl < NLOG) { void *p[15]; Log *g = &L[nl++]; g->pc = a; for (int i = 0; i < 15; i++) p[i] = &g->r[i]; uc_reg_read_batch(u, RID, p, 15); }
    }
    if (a < 0x80000 && R68[a] == 0x4E && R68[a + 1] == 0x73) { parou = 3; uc_emu_stop(u); return; }     /* rte: feito a mao (o Unicorn nao trata) */
    if ((a == 0x3C9C && RAM[0xEC1C] == 0) || a == 0x5A68 || a == 0x5B16 || a == 0x5B68) { parou = 1; uc_emu_stop(u); }
}
static void be16(u8 *p, u16 v) { p[0] = v >> 8; p[1] = v; }
static u16 g16(u8 *p) { return p[0] << 8 | p[1]; }
static int cbit[2];
static void hw(uc_engine *u, uc_mem_type t, uint64_t a, int n, int64_t v, void *d) {
    u32 o = a - 0x1E0000;
    if (n == 4) { hw(u, t, a, 2, v >> 16, d); hw(u, t, a + 2, 2, v & 0xFFFF, d); return; }
    if (n != 2) return;
    be16(HW + o, v);
    if (o >= 0x10000 && o < 0x11000) { int32_t r = (int16_t)g16(HW + 0x10000) * (int16_t)g16(HW + 0x10002); if ((o & 6) < 4) { be16(HW + 0x10004, r >> 16); be16(HW + 0x10006, r); } return; }
    if (o < 0x1000 || (o >= 0x11000 && o < 0x12000)) {
        int k = o >= 0x11000; u8 *p = HW + (k ? 0x11000 : 0); o &= 15;
        if (o == 8) { be16(p + 8, 0); cbit[k] = 0; }
        if (o == 4) { int16_t x = g16(p), y = g16(p + 2), z = g16(p + 4), mn = x < y ? x : y, mx = x < y ? y : x; if (z >= mn && z <= mx) be16(p + 8, g16(p + 8) | 1 << cbit[k]); cbit[k]++; }
    }
}
static bool semmapa(uc_engine *u, uc_mem_type t, uint64_t a, int n, int64_t v, void *d) {
    u32 pc; uc_reg_read(u, UC_M68K_REG_PC, &pc); if (a >> 24 == 0x10) { static int f; if (!f++) printf("alias %d\n", uc_mem_map_ptr(u, 0x10000000, 0x80000, UC_PROT_ALL, R68)); return true; } fprintf(stderr, "68000: acesso fora do mapa %llx tipo %d pc %x\n  ultimos:", (unsigned long long)a, t, pc); for (int i = nl > 20 ? nl - 20 : 0; i < nl; i++) fprintf(stderr, " %x", L[i].pc); fputs("\n", stderr); if (t == UC_MEM_FETCH_UNMAPPED) exit(3);
    uc_mem_map_ptr(u, a & ~0xFFFull, 0x1000, UC_PROT_ALL, LIXO); return true;
}
static u32 sim(const char *arq, const char *n) {
    FILE *f = fopen(arq, "r"); char l[200], k[100]; u32 v; while (fgets(l, 200, f)) if (sscanf(l, "%x %99s", &v, k) == 2 && !strcmp(k, n)) { fclose(f); return v; }
    fprintf(stderr, "falta simbolo %s\n", n); exit(1);
}
/* registradores do SA-1 */
static u8 S1[0x200]; static u32 mres;
static void iog(u16 o, u8 v) {
    if (o < 0x2200 || o >= 0x2400) return;
    S1[o - 0x2200] = v;
    if (o == 0x2254) {
        int16_t a = S1[0x51] | S1[0x52] << 8, b = S1[0x53] | S1[0x54] << 8;
        if (S1[0x50] & 1) { u16 ub = b; int q = ub ? a / ub : 0, r = ub ? a % ub : 0; if (r < 0) { r += ub; q--; } mres = (u16)q | (u32)r << 16; }
        else mres = (int32_t)a * b;
    }
}
static u8 iol(u16 o) { if (o >= 0x2306 && o < 0x230A) return mres >> 8 * (o - 0x2306); return 0; }
static void esp(u32 a, u8 v) { if (a >> 16 >= 0x40 && a >> 16 < 0x44) QUEM[a & 0x3FFFF] = ultimo; }

static u32 semente; static int rnd(void) { semente = semente * 1103515245 + 12345; return semente >> 16 & 0x7FFF; }
static int fase = 0, persona = 0;
static int tsel = -1, tfase = -1, quadro_atual;
static void poe(u16 a, u8 v) { RAM[a] = v; BW[a ^ 1] = v; }
static void bot(int q) { /* P1: 7 esq 6 dir 5 cima 4 baixo 2 magia 1 ataque 0 pulo; SVC: 0 ficha 4 start1 */
    static int dir, ate, modo = -1; u8 p = 0xFF, s = 0xFF;
    if (modo < 0) modo = getenv("MODO") ? atoi(getenv("MODO")) : 0;      /* 0 invencivel, 1 mortal, 2 so assiste */
    if (modo == 2) { P1P2 = 0xFFFF; SVC = 0xFF; return; }
    if (q > 300 && q % 600 < 4) s &= ~1;
    if (q > 300 && q % 600 > 60 && q % 60 < 4) s &= ~0x10;
    if (tsel > tfase) {
        int t = q - tsel; if (fase > 0) poe(0xED4A, fase);
        if (t > 90 && t % 60 < 5 && RAM[0xC022] != persona) p &= ~0x40;
        if (t > 360 && t % 30 < 5 && RAM[0xC022] == persona) p &= ~2;
        P1P2 = p << 8 | 0xFF; SVC = 0xFF; return;
    }
    if (q > ate) { int r = rnd() % 10; dir = r < 5 ? 0x40 : r < 6 ? 0x80 : r < 8 ? 0x60 : 0x50; ate = q + 10 + rnd() % 50; }
    p &= ~dir; if (q % 14 < 5 && rnd() % 5) p &= ~2; if (rnd() % 60 == 0) p &= ~1; if (rnd() % 900 == 0) p &= ~4;
    if (tfase > 0 && modo == 0) {
        poe(0xC070, 0x50); poe(0xE018, 5);
        if (q % 120 == 0) for (u32 a = 0xC400; a < 0xE000; a += 0x100) if (RAM[a] & 0x80 && RAM[a + 0x70] > 1 && RAM[a + 0x70] < 0x80) poe(a + 0x70, 1);
        if (rnd() % 700 == 0) { static const u8 NM[3] = {6, 6, 4}; poe(0xE030, 1 + rnd() % NM[persona % 3]); }
    }
    P1P2 = p << 8 | 0xFF; SVC = s;
}
static void mcu(void) {
    be16(RAM + 0xECD0, P1P2); be16(RAM + 0xEC96, SVC << 8);
    if (!g16(RAM + 0xECD8) && !g16(RAM + 0xECDA) && !g16(RAM + 0xECDC) && !g16(RAM + 0xECDE)) { be16(RAM + 0xECD8, 0x048C); be16(RAM + 0xECDA, 0x159D); be16(RAM + 0xECDC, 0x26AE); be16(RAM + 0xECDE, 0x37BF); }
    if (RAM[0xECFC]) RAM[0xECFC] = 0;
}
static int erros, maxerros = 40;
static u8 JA[0x80000], JAV[0x80000];
#define CHECA(nome, big, base, ini, tam) for (u32 i_ = ini; i_ < (ini) + (tam); i_++) if (!((i_ & 12) == 12 && ((big) == SPR || (big) == RAM && i_ >= 0xF400 && i_ < 0xFC00)) && (big)[i_] != BW[(base) + (i_ ^ 1)]) { \
    if (n++ < 6) printf("  quadro %d %s+%04x: 68k %02x snes %02x (gravado no bloco %x)\n", q, nome, i_, (big)[i_], BW[(base) + (i_ ^ 1)], QUEM[(base) + (i_ ^ 1)]); BW[(base) + (i_ ^ 1)] = (big)[i_]; }
static u64 PQ[0x80000], PT[0x80000], pc0; static u32 NV[0x80000], pant; static int pesados;   /* perfil dos quadros pesados (PERFIL=ciclos) */
int main(int c, char **v) {
    FILE *f = fopen(v[1], "rb"); R68 = aligned_alloc(4096, 0x80000); if (fread(R68, 1, 0x80000, f) < 0x40000) return 1; fclose(f);
    ROMS = malloc(0x400000); f = fopen(v[2], "rb"); if (fread(ROMS, 1, 0x400000, f) != 0x400000) return 1; fclose(f);
    MAPA = calloc(0x400000, 4); MASC = calloc(0x400000, 4); LIDER = calloc(0x80000, 1); QUEM = calloc(0x40000, 4); L = malloc(NLOG * sizeof *L);
    f = fopen(v[3], "rb"); u32 t[3]; while (fread(t, 4, 3, f) == 3) { if (t[2] >> 31) continue; MAPA[t[0] & 0x3FFFFF] = t[1]; MASC[t[0] & 0x3FFFFF] = t[2]; LIDER[t[1]] = 1; } fclose(f);
    int quadros = atoi(v[5]); semente = atoi(v[6]); if (c > 7) fase = atoi(v[7]); if (c > 8) persona = atoi(v[8]);
    int quieto = getenv("QUIETO") != 0;
    for (int i = 0; i < 8; i++) { RID[i] = UC_M68K_REG_D0 + i; if (i < 7) RID[8 + i] = UC_M68K_REG_A0 + i; }
    uc_err e = uc_open(UC_ARCH_M68K, UC_MODE_BIG_ENDIAN, &uc); if (e) { puts(uc_strerror(e)); return 1; }
    uc_ctl_set_cpu_model(uc, UC_CPU_M68K_M68000);
    memset(LIXO, 0, sizeof LIXO); memset(PORT, 0xFF, sizeof PORT); PORT[0x2001] = 0xFD;
    uc_mem_map_ptr(uc, 0, 0x80000, UC_PROT_ALL, R68); uc_mem_map_ptr(uc, 0x10000000, 0x80000, UC_PROT_ALL, R68); uc_mem_map_ptr(uc, 0x100000, 0x10000, UC_PROT_ALL, TILE); uc_mem_map_ptr(uc, 0x110000, 0x1000, UC_PROT_ALL, TXT);
    uc_mem_map_ptr(uc, 0x140000, 0x1000, UC_PROT_ALL, PAL); uc_mem_map_ptr(uc, 0x200000, 0x1000, UC_PROT_ALL, SPR); uc_mem_map_ptr(uc, 0xC40000, 0x4000, UC_PROT_ALL, PORT);
    uc_mem_map_ptr(uc, 0x1E0000, 0x20000, UC_PROT_ALL, HW); uc_mem_map_ptr(uc, 0xFE0000, 0x1000, UC_PROT_ALL, LIXO); uc_mem_map_ptr(uc, 0xFF0000, 0x10000, UC_PROT_ALL, RAM); uc_mem_map_ptr(uc, 0xFFFF0000, 0x10000, UC_PROT_ALL, RAM);
    uc_hook h1, h2, h3; uc_hook_add(uc, &h1, UC_HOOK_CODE, hk, 0, 1, 0); uc_hook_add(uc, &h2, UC_HOOK_MEM_WRITE, hw, 0, 0x1E0000, 0x1F1FFF); uc_hook_add(uc, &h3, UC_HOOK_MEM_UNMAPPED, semmapa, 0, 1, 0);
    u32 pc = 0x40E, sr = 0x2700; uc_reg_write(uc, UC_M68K_REG_SR, &sr);
    /* lado SNES */
    io_gr = iog; io_le = iol; espia = esp; fM = fXf = 0; rPB = 0; rPC = sim(v[4], "sa1_inicio"); u32 EV = sim(v[4], "espera_vblank"), SC = sim(v[4], "som_comando");
    u64 cant = 0, cmax = 0; u32 hist[64] = {0}; int hn = 0; u64 csoma = 0; int nq = 0, acima = 0; u32 fant = 0;
    for (int q = 0; q < quadros; q++) {
        /* 68000 ate a proxima espera */
        nl = 0; inst = 0;
        for (;;) {
            parou = 0; e = uc_emu_start(uc, pc, 0xFFFFFFF0, 0, 0);
            if (parou != 3) break;
            u32 sp; u8 b[6]; uc_reg_read(uc, UC_M68K_REG_A7, &sp); uc_mem_read(uc, sp, b, 6); sp += 6; sr = g16(b); pc = g16(b + 2) << 16 | g16(b + 4); uc_reg_write(uc, UC_M68K_REG_A7, &sp); uc_reg_write(uc, UC_M68K_REG_SR, &sr);
        }
        if (e && parou != 1) { uc_reg_read(uc, UC_M68K_REG_PC, &pc); printf("quadro %d: 68000 erro %s pc %x\n", q, uc_strerror(e), pc); return 1; }
        if (parou == 2) return 1;
        uc_reg_read(uc, UC_M68K_REG_PC, &pc); tot68 += inst;
        /* 65816 ate espera_vblank */
        int k = 0; u64 lim = cic + 60000000;
        for (;;) {
            u32 a = (u32)rPB << 16 | rPC;
            if (a == EV) break;
            if (a >= 0xC00000) { u32 m = MAPA[a & 0x3FFFFF];
                if (m) { PQ[pant] += cic - pc0; pc0 = cic; pant = m; NV[m]++;
                    hist[hn++ & 63] = m; ultimo = m; if (m == 0xCEA) tsel = q; if (m == 0xF56) tfase = q; JAV[m] = 1;
                    if (k >= nl || L[k].pc != m) {
                        printf("quadro %d: desvio diferente: snes em %x, 68000 em %x (bloco %d de %d)\n  ultimos:", q, m, k < nl ? L[k].pc : 0, k, nl);
                        for (int i = 24; i >= 1; i--) printf(" %x", hist[(hn - i) & 63]); puts(""); return 2;
                    }
                    u32 mk = MASC[a & 0x3FFFFF];
                    for (int i = 0; i < 15; i++) {
                        u32 s = IR[4 * i] | IR[4 * i + 1] << 8 | IR[4 * i + 2] << 16 | (u32)IR[4 * i + 3] << 24, d = L[k].r[i], w = (mk >> i & 1) ? i > 7 ? 0xFFFFFF : 0xFFFFFFFF : 0xFFFF;
                        if (i > 7 && (u16)s == (u16)d && (u16)s < 8 && (s >> 16) + 1 == d >> 16 || i > 7 && (u16)s < 8 && s == 0xFFFF0000 + (d & 7)) continue;   /* ponteiro que so passou do fim do banco */
                        if ((s ^ d) & w) { int volta = !i && (m == 0x7B3C || m == 0x7B1C || m == 0x7B2C);   /* D0 = endereco de retorno: 3 bytes no 65816 */
                            if (!volta && !JA[m]) { JA[m] = 1; if (erros++ < maxerros) { if (getenv("HW")) { for (int z = 0; z < 16; z++) printf("%02x ", HW[0x11000 + z]); printf("| "); for (int z = 0; z < 16; z++) printf("%02x ", BW[0x2A000 + (z ^ 1)]); puts(""); } if (getenv("A0")) printf("[A0 %08x] ", L[k].r[8]); printf("quadro %d bloco %x (vindo de %x): %c%d snes %08x 68k %08x mascara %x\n", q, m, hist[(hn - 2) & 63], i < 8 ? 'D' : 'A', i & 7, s, d, w); } } for (int z = 0; z < 4; z++) IR[4 * i + z] = d >> 8 * z; }
                    }
                    k++; ncmp++;
                }
            }
            if (a == SC) { rPC = 0; u16 t = pl(); t |= pl() << 8; rPB = pl(); rPC = t + 1; continue; }
            passo();
            if (parado) { printf("quadro %d: 65816 parou (%d) em %06x ultimo bloco %x; P1 = %02x:%02x%02x A = %04x\n", q, parado, a, ultimo, IR[0x42], IR[0x41], IR[0x40], rA); return 2; }
            if (cic > lim) { printf("quadro %d: 65816 preso perto de %x em %02x:%04x S %04x\n", q, ultimo, rPB, rPC, rS); for (int i = 30; i >= 1; i--) printf(" %x", hist[(hn - i) & 63]); puts(""); return 2; }
        }
        if (k != nl) { printf("quadro %d: snes parou em %x, faltaram %d blocos (proximo %x)\n", q, ultimo, nl - k, L[k].pc); return 2; }
        int n = 0;
        CHECA("ram", RAM, 0, 0xC000, 0x3C00) CHECA("ram", RAM, 0, 0xFF00, 0x100) CHECA("tile", TILE, 0x10000, 0, 0x10000) CHECA("texto", TXT, 0x20000, 0, 0x1000) CHECA("paleta", PAL, 0x30000, 0, 0x1000) CHECA("sprite", SPR, 0, 0, 0x800)
        if (n) { printf("quadro %d: %d bytes diferentes\n", q, n); if ((erros += 1) > maxerros) return 3; }
        u64 g = cic - cant; cant = cic; if (q > 3) { csoma += g; nq++; if (g > cmax) cmax = g; if (g > 178000) acima++; }
        PQ[pant] += cic - pc0; pc0 = cic; if (getenv("PERFIL")) { if (g > atoi(getenv("PERFIL")) && g < 500000) { pesados++; for (u32 i = 0; i < 0x80000; i++) PT[i] += PQ[i]; } memset(PQ, 0, sizeof PQ); }
        if (getenv("CARGA")) printf("q %d 68k %d snes %llu tela %x fase %x\n", q, inst, (unsigned long long)g, 0, RAM[0xED4A]);
        /* quadro: entradas, i8751 e IRQ4 nos dois lados */
        bot(q); mcu();
        u16 w = P1P2; BW[0xECD0] = w; BW[0xECD1] = w >> 8; BW[0xEC97] = SVC; BW[0xEC96] = 0;
        { u16 t = pl(); t |= pl() << 8; rPB = pl(); rPC = t + 1; }
        u32 sp; uc_reg_read(uc, UC_M68K_REG_A7, &sp); uc_reg_read(uc, UC_M68K_REG_SR, &sr);
        u8 b[6] = {sr >> 8, sr, pc >> 24, pc >> 16, pc >> 8, pc}; sp -= 6; uc_mem_write(uc, sp, b, 6); uc_reg_write(uc, UC_M68K_REG_A7, &sp); sr |= 0x2400; uc_reg_write(uc, UC_M68K_REG_SR, &sr); pc = 0x2F60;
    }
    if (getenv("PERFIL")) { FILE *g = fopen("perfil.txt", "w"); for (u32 i = 0; i < 0x80000; i++) if (PT[i]) fprintf(g, "%llu %x\n", (unsigned long long)(PT[i] / (pesados ? pesados : 1)), i); fclose(g); printf("%d quadros pesados; ", pesados); }
    if (getenv("COB")) { FILE *g = fopen(getenv("COB"), "wb"); fwrite(JAV, 1, 0x80000, g); fclose(g); }
    printf("fase final %d; ", RAM[0xED4A]);
    if (!quieto) printf("%d quadros, %d blocos comparados, %d erros; 68000: %.0f instr/quadro; SA-1: media %.0f, max %llu ciclos/quadro (orcamento 178.900); %d quadros acima\n", quadros, ncmp, erros, (double)tot68 / quadros, (double)csoma / (nq ? nq : 1), (unsigned long long)cmax, acima);
    return erros != 0;
}
