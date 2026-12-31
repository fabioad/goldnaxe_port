/* frontend libretro minimo: roda sem janela, com entradas roteirizadas, e grava capturas PPM */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>
#include <stdint.h>
#include <dlfcn.h>
#include <stdbool.h>
struct ginfo { const char *path; const void *data; size_t size; const char *meta; };
static uint8_t fb[1024*1024*4]; static unsigned W, H; static int fmt = 0; static uint16_t pad[2]; static int quadro;
static FILE *wav;
static void logf_(int l, const char *f, ...) { if (l < 2 && !getenv("LOG")) return; va_list a; va_start(a, f); vfprintf(stderr, f, a); va_end(a); }
static bool env(unsigned c, void *d) {
    if (c == 10) { fmt = *(int *)d; return true; }
    if (c == 27) { *(void **)d = (void *)logf_; return true; }
    if (c == 9 || c == 31) { *(const char **)d = "."; return true; }
    if (c == 15) return false;
    if (c == 3) { *(bool *)d = true; return true; }
    if (c == 17) { *(bool *)d = false; return true; }
    return false;
}
static void video(const void *d, unsigned w, unsigned h, size_t p) { if (!d) return; W = w; H = h; for (unsigned y = 0; y < h; y++) memcpy(fb + y * w * (fmt == 1 ? 4 : 2), (char *)d + y * p, w * (fmt == 1 ? 4 : 2)); }
static void audio(int16_t l, int16_t r) { if (wav) { int16_t s[2] = {l, r}; fwrite(s, 2, 2, wav); } }
static size_t audiob(const int16_t *d, size_t n) { if (wav) fwrite(d, 4, n, wav); return n; }
static void poll(void) {}
static int16_t inp(unsigned port, unsigned dev, unsigned idx, unsigned id) { if (port > 1) return 0; if (id == 256) return pad[port]; return pad[port] >> id & 1; }
static void grava(const char *n) { FILE *f = fopen(n, "wb"); fprintf(f, "P6 %u %u 255\n", W, H); for (unsigned i = 0; i < W * H; i++) { uint8_t c[3];
    if (fmt == 1) { uint32_t v = ((uint32_t *)fb)[i]; c[0] = v >> 16; c[1] = v >> 8; c[2] = v; } else { uint16_t v = ((uint16_t *)fb)[i]; if (fmt == 2) { c[0] = v >> 11 << 3; c[1] = (v >> 5 & 63) << 2; c[2] = (v & 31) << 3; } else { c[0] = v >> 10 << 3; c[1] = (v >> 5 & 31) << 3; c[2] = (v & 31) << 3; } }
    fwrite(c, 1, 3, f); } fclose(f); }
/* uso: front nucleo rom quadros pasta passo roteiro   (roteiro: linhas "ini fim pad mascara_hex") */
int main(int c, char **v) {
    void *h = dlopen(v[1], RTLD_NOW); if (!h) { puts(dlerror()); return 1; }
#define S(n) void *(*n)() = dlsym(h, #n)
    S(retro_set_environment); S(retro_set_video_refresh); S(retro_set_audio_sample); S(retro_set_audio_sample_batch); S(retro_set_input_poll); S(retro_set_input_state); S(retro_init); S(retro_run); S(retro_get_memory_data); S(retro_get_memory_size);
    bool (*retro_load_game)(const struct ginfo *) = dlsym(h, "retro_load_game");
    retro_set_environment(env); retro_set_video_refresh(video); retro_set_audio_sample(audio); retro_set_audio_sample_batch(audiob); retro_set_input_poll(poll); retro_set_input_state(inp); retro_init();
    FILE *f = fopen(v[2], "rb"); static uint8_t rom[0x800000]; size_t n = fread(rom, 1, sizeof rom, f); fclose(f); struct ginfo g = {v[2], rom, n, 0};
    if (!retro_load_game(&g)) { puts("nao carregou"); return 1; }
    struct { int a, b, p, m; } R[4000]; int nr = 0; if (c > 6 && (f = fopen(v[6], "r"))) { while (nr < 4000 && fscanf(f, "%d %d %d %x", &R[nr].a, &R[nr].b, &R[nr].p, &R[nr].m) == 4) nr++; fclose(f); }
    int nq = atoi(v[3]), passo = atoi(v[5]); char nome[300]; if (getenv("WAV")) wav = fopen(getenv("WAV"), "wb");
    FILE *ram = getenv("RAMQ") ? fopen(getenv("RAMQ"), "wb") : 0;
    for (quadro = 0; quadro < nq; quadro++) {
        pad[0] = pad[1] = 0; for (int i = 0; i < nr; i++) if (quadro >= R[i].a && quadro < R[i].b) pad[R[i].p] |= R[i].m;
        if (getenv("FASE")) { static int fs = -1, ps; static uint32_t sm = 7; if (fs < 0) { fs = atoi(getenv("FASE")); ps = getenv("PERS") ? atoi(getenv("PERS")) : 0; }
            uint8_t *b = (uint8_t *)retro_get_memory_data(0); 
#define POE(a, v) b[(a) ^ 1] = v
#define RD ((sm = sm * 1103515245 + 12345) >> 16 & 0x7FFF)
            if (quadro > 720 && quadro < 1250 && fs) POE(0xED4A, fs);
            if (quadro > 740 && quadro < 980 && quadro % 40 < 5 && b[0xC022 ^ 1] != ps) pad[0] |= 0x40;
            if (quadro > 1500) { POE(0xC070, 0x50); POE(0xE018, 5);
                if (quadro % 120 == 0) for (int a = 0xC400; a < 0xE000; a += 0x100) if (b[a ^ 1] & 0x80 && b[(a + 0x70) ^ 1] > 1 && b[(a + 0x70) ^ 1] < 0x80) POE(a + 0x70, 1);
                if (RD % 700 == 0) { static const uint8_t NM[3] = {6, 6, 4}; POE(0xE030, 1 + RD % NM[ps]); } } }
        { static struct { int q, c; } SM[64]; static int ns = -1; if (ns < 0) { ns = 0; char *e = getenv("SOM"); while (e && *e) { int q, c, k; if (sscanf(e, "%d:%x%n", &q, &c, &k) != 2) break; SM[ns].q = q; SM[ns++].c = c; e += k; while (*e == ',') e++; } }
          for (int i = 0; i < ns; i++) if (SM[i].q == quadro) ((uint8_t *)retro_get_memory_data(0))[0xECFC ^ 1] = SM[i].c; }
        retro_run();
        if (passo && quadro % passo == passo - 1) { snprintf(nome, 300, "%s/%05d.ppm", v[4], quadro + 1); grava(nome); if (getenv("EST")) { snprintf(nome, 300, "%s/%05d.st", v[4], quadro + 1); FILE *q = fopen(nome, "wb"); fwrite(retro_get_memory_data(0), 1, 0x40000, q); fwrite(retro_get_memory_data(2), 1, 0x20000, q); fclose(q); } }
        if (ram) { uint8_t *w = (uint8_t *)retro_get_memory_data(2); fwrite(w, 1, 0x100, ram); }
    }
    if (getenv("ESTADO")) { size_t (*retro_serialize_size)(void) = dlsym(h, "retro_serialize_size"); bool (*retro_serialize)(void *, size_t) = dlsym(h, "retro_serialize"); size_t z = retro_serialize_size(); void *m = malloc(z); retro_serialize(m, z); f = fopen(getenv("ESTADO"), "wb"); fwrite(m, 1, z, f); fclose(f); }
    if (getenv("WRAM")) { f = fopen(getenv("WRAM"), "wb"); fwrite((void *)retro_get_memory_data(2), 1, 0x20000, f); fclose(f); }
    if (getenv("VRAM")) { f = fopen(getenv("VRAM"), "wb"); void *m = retro_get_memory_data(3); if (m) fwrite(m, 1, 0x10000, f); fclose(f); }
    if (getenv("SRAM")) { f = fopen(getenv("SRAM"), "wb"); void *m = retro_get_memory_data(0); if (m) fwrite(m, 1, 0x40000, f); fclose(f); }
    return 0;
}
